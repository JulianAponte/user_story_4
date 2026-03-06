# StreamHub - MongoDB

## 1. Creación de Base de Datos

Se creó la base de datos:

```js
use streamHub
```

Esto permite comenzar a trabajar.

---

## 2. Creación e Inserción de Datos

Se crearon tres colecciones principales:

- users
- content
- reviews

Se insertaron datos usando:

```js
insertMany()
```

Esto permitió:

- Tener usuarios con distintos países y tipos de suscripción.
- Tener películas y series con diferentes géneros.
- Tener reseñas conectadas mediante userId y contentId.
- Simular distintos casos reales (usuarios activos, inactivos, con historial variado, etc).

---

## 3. Consultas y Filtros

Se realizaron consultas usando operadores avanzados de MongoDB:

- $gt → Mayor que  
- $lt → Menor que  
- $eq → Igual  
- $in → Dentro de un arreglo  
- $and → Varias condiciones obligatorias  
- $or → Una condición u otra  
- $regex → Búsqueda por texto  

Ejemplos realizados:

- Películas de más de 120 minutos.
- Usuarios menores de 25 años.
- Contenido por género.
- Usuarios Premium activos en ciertos países.
- Búsqueda por título sin importar mayúsculas/minúsculas.

---

## 4. Actualizaciones y Eliminaciones

### updateOne()

Se utilizó para modificar un solo documento:
- Actualizar el rating de una reseña.
- Desactivar una suscripción.

### updateMany()

Se utilizó para modificar múltiples documentos:
- Modificar rating de todas las películas.
- Activar suscripciones Premium.

### deleteOne()

Eliminar un documento específico bajo una condición.

### deleteMany()

Eliminar múltiples documentos que cumplan una condición.

---

## 5. Creación de Índices (Optimización)

Se crearon índices para mejorar el rendimiento de búsquedas frecuentes:

```js
db.contents.createIndex({ title: 1 })
db.contents.createIndex({ genre: 1 })
db.contents.createIndex({ rating: -1 })
```

### Justificación:

- **title** → Optimiza búsquedas por nombre.
- **genre** → Mejora filtros por categoría.
- **rating** → Permite ordenar más rápido por mejor calificación.

Sin índices, MongoDB realiza un escaneo completo.

Con índices, la búsqueda es más eficiente y rápida.

---

## 6. Funciones de Agregación (Aggregate)

Se implementaron pipelines de agregación para generar métricas del sistema.

### - 1. Promedio de rating por contenido

```js
db.reviews.aggregate([
  {
    $group: {
      _id: "$contentId",
      averageRating: { $avg: "$rating" },
      totalReviews: { $sum: 1 }
    }
  },
  {
    $sort: { averageRating: -1 }
  }
])
```

Permite:

- Calcular el promedio de calificaciones por contenido.
- Contar cuántas reseñas tiene cada uno.
- Ordenar de mayor a menor rating.

Operadores usados:
✔ $group  
✔ $sort  

---

### - 2. Géneros más frecuentes

```js
db.content.aggregate([
  { $unwind: "$genre" },
  {
    $group: {
      _id: "$genre",
      total: { $sum: 1 }
    }
  },
  { $sort: { total: -1 } },
  {
    $project: {
      genre: "$_id",
      total: 1,
      _id: 0
    }
  }
])
```

Permite:

- Separar cada género del arreglo.
- Contar cuántas veces aparece.
- Ordenarlos por frecuencia.
- Mostrar solo los campos necesarios.

Operadores usados:
✔ $unwind  
✔ $group  
✔ $sort  
✔ $project  

---

## * *Se entrega mongoDB.md con el contenido y explicación de cada comando ingresado en Mongodb Shell para mayor comodida visual en VS Code.* *
CREATE DATABASE
use streamHub



CREATE & INSERT DATA IN COLLECTIONS:

db.users.insertMany([
  {
    username: "carlos_dev",
    email: "carlos@email.com",
    age: 22,
    country: "Colombia",
    subscription: {
      type: "Premium",
      startDate: new Date("2025-01-01"),
      active: true
    },
    watchHistory: [
      {
        contentId: ObjectId(),
        watchedAt: new Date("2026-03-01"),
        progress: 100
      },
      {
        contentId: ObjectId(),
        watchedAt: new Date("2026-03-02"),
        progress: 65
      }
    ],
    createdAt: new Date("2025-01-01")
  },

  {
    username: "laura_stream",
    email: "laura@email.com",
    age: 27,
    country: "Mexico",
    subscription: {
      type: "Standard",
      startDate: new Date("2024-06-15"),
      active: true
    },
    watchHistory: [
      {
        contentId: ObjectId(),
        watchedAt: new Date("2026-02-20"),
        progress: 100
      }
    ],
    createdAt: new Date("2024-06-15")
  },

  {
    username: "andres_binge",
    email: "andres@email.com",
    age: 31,
    country: "Argentina",
    subscription: {
      type: "Basic",
      startDate: new Date("2023-09-10"),
      active: false
    },
    watchHistory: [],
    createdAt: new Date("2023-09-10")
  },

  {
    username: "sofia_series",
    email: "sofia@email.com",
    age: 24,
    country: "España",
    subscription: {
      type: "Premium",
      startDate: new Date("2025-03-01"),
      active: true
    },
    watchHistory: [
      {
        contentId: ObjectId(),
        watchedAt: new Date("2026-03-03"),
        progress: 100
      },
      {
        contentId: ObjectId(),
        watchedAt: new Date("2026-03-04"),
        progress: 100
      },
      {
        contentId: ObjectId(),
        watchedAt: new Date("2026-03-05"),
        progress: 40
      }
    ],
    createdAt: new Date("2025-03-01")
  },

  {
    username: "mateo_movies",
    email: "mateo@email.com",
    age: 19,
    country: "Chile",
    subscription: {
      type: "Standard",
      startDate: new Date("2026-01-10"),
      active: true
    },
    watchHistory: [
      {
        contentId: ObjectId(),
        watchedAt: new Date("2026-03-01"),
        progress: 15
      }
    ],
    createdAt: new Date("2026-01-10")
  }
])


db.content.insertMany([
  {
    title: "Interstellar",
    type: "movie",
    genre: ["Sci-Fi", "Drama"],
    duration: 169,
    releaseYear: 2014,
    rating: 4.8,
    actors: [
      {
        name: "Matthew McConaughey",
        role: "Cooper"
      },
      {
        name: "Anne Hathaway",
        role: "Brand"
      }
    ],
    createdAt: new Date("2026-01-01")
  },

  {
    title: "Dark",
    type: "series",
    genre: ["Sci-Fi", "Thriller", "Mystery"],
    seasons: 3,
    episodes: 26,
    releaseYear: 2017,
    rating: 4.6,
    actors: [
      {
        name: "Louis Hofmann",
        role: "Jonas"
      },
      {
        name: "Lisa Vicari",
        role: "Martha"
      }
    ],
    createdAt: new Date("2026-01-05")
  },

  {
    title: "The Social Network",
    type: "movie",
    genre: ["Drama", "Biography"],
    duration: 120,
    releaseYear: 2010,
    rating: 4.4,
    actors: [
      {
        name: "Jesse Eisenberg",
        role: "Mark Zuckerberg"
      },
      {
        name: "Andrew Garfield",
        role: "Eduardo Saverin"
      }
    ],
    createdAt: new Date("2026-01-10")
  }
])



db.reviews.insertMany([
  {
    userId: ObjectId("69a7e3e6221c58834dc252c1"),
    contentId: ObjectId("69a7e59e221c58834dc252c6"),
    rating: 5,
    comment: "Interstellar es simplemente increíble.",
    createdAt: new Date("2026-03-01")
  },
  {
    userId: ObjectId("69a7e3e6221c58834dc252c2"),
    contentId: ObjectId("69a7e59e221c58834dc252c6"),
    rating: 4,
    comment: "Muy buena película, un poco larga.",
    createdAt: new Date("2026-03-02")
  },
  {
    userId: ObjectId("69a7e3e6221c58834dc252c3"),
    contentId: ObjectId("69a7e59e221c58834dc252c7"),
    rating: 5,
    comment: "Dark es una obra maestra de ciencia ficción.",
    createdAt: new Date("2026-03-03")
  },
  {
    userId: ObjectId("69a7e3e6221c58834dc252c4"),
    contentId: ObjectId("69a7e59e221c58834dc252c7"),
    rating: 4,
    comment: "Serie compleja pero muy interesante.",
    createdAt: new Date("2026-03-04")
  },
  {
    userId: ObjectId("69a7e3e6221c58834dc252c5"),
    contentId: ObjectId("69a7e59e221c58834dc252c8"),
    rating: 3,
    comment: "Buena historia sobre tecnología.",
    createdAt: new Date("2026-03-05")
  },
  {
    userId: ObjectId("69a7e3e6221c58834dc252c1"),
    contentId: ObjectId("69a7e59e221c58834dc252c7"),
    rating: 5,
    comment: "Dark me dejó pensando varios días.",
    createdAt: new Date("2026-03-06")
  },
  {
    userId: ObjectId("69a7e3e6221c58834dc252c4"),
    contentId: ObjectId("69a7e59e221c58834dc252c6"),
    rating: 4,
    comment: "La volvería a ver sin dudarlo.",
    createdAt: new Date("2026-03-07")
  },
  {
    userId: ObjectId("69a7e3e6221c58834dc252c2"),
    contentId: ObjectId("69a7e59e221c58834dc252c8"),
    rating: 2,
    comment: "No fue lo que esperaba.",
    createdAt: new Date("2026-03-08")
  }
])


CONSULTAS Y FILTRADOS:


PELÍCULAS DE 2H O MÁS:
db.content.find({
  type: "movie",
  duration: { $gt: 120 }
})


USUARIOS MENORES DE 25 AÑOS:
db.users.find({
  age: { $lt: 25 }
})


CONTENIDOS POR CALIFICACIÓN EXACTA:
db.content.find({
  rating: { $eq: 4.8 }
})


CONTENIDO POR GÉNERO:
db.content.find({
  genre: { $in: ["Sci-Fi", "Drama"] }
})


USUARIOS CON MEMBRESÍA POR PAÍS:
db.users.find({
  $and: [
    { "subscription.type": "Premium" },
    { "subscription.active": true },
    {
      $or: [
        { country: "Colombia" },
        { country: "Mexico" }
      ]
    }
  ]
})


CONTENIDO POR TÍTULO:
db.content.find({
  title: { $regex: "dark", $options: "i" }
})


UPDATE ONE:

ACTUALIZAR UNA REVIEW:
db.reviews.updateOne(
  { 
    userId: ObjectId("69a7e3e6221c58834dc252c5"),
    contentId: ObjectId("69a7e59e221c58834dc252c8")
  },
  { 
    $set: { rating: 4 }
  }
)


DESACTIVAR LA SUBSCRIPCIÓN DE UN USUARIO:
db.users.updateOne(
  { username: "andres_binge" },
  {
    $set: { "subscription.active": false }
  }
)


UPDATE MANY:

BAJAR LA CALIFICACIÓN DE TODAS LAS PELÍCULAS:
db.content.updateMany(
  { type: "movie" },
  {
    $inc: { rating: 0.1 }
  }
)


ACTIVAR LA SUBSCRIPCIÓN A TODOS LOS USUARIOS:
db.users.updateMany(
  { "subscription.type": "Premium" },
  {
    $set: { "subscription.active": true }
  }
)


DELETE MANY:

ELIMINAR UN SOLO REVIEW:
db.reviews.deleteOne({
  userId: ObjectId("69a7e3e6221c58834dc252c2"),
  contentId: ObjectId("69a7e59e221c58834dc252c8")
})

ELIMINAR UN USUARIO SIN SUBSCRIPCIÓN:
db.users.deleteOne({
  username: "andres_binge",
  "subscription.active": false
})


DELETE MANY:

ELIMINAR REVIEWS MENORES A 2 DE RATING:
db.reviews.deleteMany({
  rating: { $lt: 2 }
})

ELIMINAR USUARIOS MENORES DE 25:
db.users.deleteMany({
  age: { $lt: 25 }
})



CREACIÓN DE INDEX PRA BÚSQUEDAS MÁS RÁPIDAS:

POR TÍTULO:
db.contents.createIndex({ title: 1 })


POR GÉNERO:
db.contents.createIndex({ genre: 1 })


POR RATING:
db.contents.createIndex({ rating: -1 })



FUNCIONES DE AGREGACIÓN:

PROMEDIO POR RATING:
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


GÉNEROS MÁS FRECUENTES:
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
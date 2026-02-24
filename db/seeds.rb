# db/seeds.rb

puts "🧹 Cleaning database..."
Book.destroy_all

puts "📚 Creating books from your collection..."
puts "=" * 50

books_data = [
  {
    name: "Where Angels Fear to Tread",
    author: Faker::Book.author,
    description: "A story of cultural clashes and family drama set in early 20th century Italy.",
    price: 14.99,
    availability: true
  },
  {
    name: "For a Breath I Tarry",
    author: Faker::Book.author,
    description: "A philosophical science fiction novel exploring consciousness and humanity.",
    price: 22.50,
    availability: true
  },
  {
    name: "Absalom, Absalom!",
    author: "William Faulkner",
    description: "A complex Southern Gothic novel exploring the rise and fall of the Sutpen family.",
    price: 18.75,
    availability: true
  },
  {
    name: "Beyond the Mexique Bay",
    author: Faker::Book.author,
    description: "A travelogue exploring the landscapes and cultures of Central America.",
    price: 16.99,
    availability: true
  },
  {
    name: "Blithe Spirit",
    author: "Noël Coward",
    description: "A witty comedy about a novelist whose séance accidentally summons his first wife's ghost.",
    price: 13.50,
    availability: true
  },
  {
    name: "This Side of Paradise",
    author: "F. Scott Fitzgerald",
    description: "The debut novel capturing the lives and morals of post-World War I youth.",
    price: 15.99,
    availability: true
  },
  {
    name: "Many Waters",
    author: "Madeleine L'Engle",
    description: "Twins travel back in time to the days of Noah and the great flood.",
    price: 19.99,
    availability: true
  },
  {
    name: "What's Become of Waring",
    author: Faker::Book.author,
    description: "A mystery surrounding a famous travel writer who may not be who they seem.",
    price: 21.25,
    availability: false
  },
  {
    name: "To Your Scattered Bodies Go",
    author: "Philip José Farmer",
    description: "Every human who ever lived awakens on the banks of a mysterious river.",
    price: 24.95,
    availability: true
  },
  {
    name: "Consider the Lilies",
    author: Faker::Book.author,
    description: "A poignant tale of the Highland Clearances in 19th century Scotland.",
    price: 17.50,
    availability: true
  },
  {
    name: "Ego Dominus Tuus",
    author: Faker::Book.author,
    description: "A poetic dialogue exploring the nature of art and the artist's identity.",
    price: 12.99,
    availability: true
  },
  {
    name: "Specimen Days",
    author: Faker::Book.author,
    description: "A collection of poems and prose capturing the essence of American life.",
    price: 16.50,
    availability: false
  },
  {
    name: "An Evil Cradling",
    author: "Brian Keenan",
    description: "A powerful memoir of being held hostage in Beirut during the Lebanese civil war.",
    price: 28.75,
    availability: true
  },
  {
    name: "A Summer Bird-Cage",
    author: "Margaret Drabble",
    description: "Two sisters navigate love, jealousy, and society in 1960s London.",
    price: 19.95,
    availability: true
  },
  {
    name: "The Torment of Others",
    author: Faker::Book.author,
    description: "A psychological thriller where a detective seeks help from a convicted murderer.",
    price: 23.50,
    availability: true
  },
  {
    name: "Dying of the Light",
    author: "George R.R. Martin",
    description: "A science fiction romance set on a dying planet at the edge of the galaxy.",
    price: 26.99,
    availability: true
  },
  {
    name: "Fear and Trembling",
    author: "Søren Kierkegaard",
    description: "A philosophical exploration of faith and the biblical story of Abraham and Isaac.",
    price: 14.95,
    availability: true
  },
  {
    name: "A Catskill Eagle",
    author: "Robert B. Parker",
    description: "A Spenser detective novel involving a complex case of murder and loyalty.",
    price: 15.99,
    availability: false
  },
  {
    name: "The Doors of Perception",
    author: "Aldous Huxley",
    description: "A philosophical essay on mystical experiences and expanding consciousness.",
    price: 13.25,
    availability: true
  }
]

books_data.each_with_index do |book_data, index|
  # Generate a random author if not specified
  if book_data[:author] == Faker::Book.author
    book_data[:author] = Faker::Book.author
  end

  # Add a unique description if needed
  book = Book.create!(book_data)

  puts "" # {index + 1}. #{book.name} - $#{book.price} - #{book.author}"
end

puts "=" * 50
puts " Done! Created #{Book.count} books."
puts "Summary:"
puts "   Total books: #{Book.count}"
puts "   Available: #{Book.where(availability: true).count}"
puts "   Out of stock: #{Book.where(availability: false).count}"
puts "   Price range: $#{Book.minimum(:price)} - $#{Book.maximum(:price)}"

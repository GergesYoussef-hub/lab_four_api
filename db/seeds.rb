User.destroy_all
Editor.destroy_all
PostEditor.destroy_all
Post.destroy_all

users = [
  { name: "Alice Creator", email: "alice@example.com" },
  { name: "Bob Creator", email: "bob@example.com" }
].map { |attrs| User.create!(attrs) }

editors = [
  { name: "Emma Editor", email: "emma@example.com" },
  { name: "Evan Editor", email: "evan@example.com" },
  { name: "Olivia Editor", email: "olivia@example.com" }
].map { |attrs| Editor.create!(attrs) }

posts = [
  { title: "Alice's First Post", body: "This is Alice's first post.", creator: users[0] },
  { title: "Bob's First Post", body: "This is Bob's first post.", creator: users[1] },
  { title: "Alice's Second Post", body: "Another update from Alice.", creator: users[0] }
].map { |attrs| Post.create!(attrs) }

PostEditor.create!(post: posts[0], editor: editors[0])
PostEditor.create!(post: posts[0], editor: editors[1])
PostEditor.create!(post: posts[1], editor: editors[1])
PostEditor.create!(post: posts[2], editor: editors[2])

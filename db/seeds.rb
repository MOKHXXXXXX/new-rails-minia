PostEditor.destroy_all
Post.destroy_all
Editor.destroy_all
User.destroy_all

user1 = User.create!(name: "Mokhtar", email: "mokhtar@iti.com")
user2 = User.create!(name: "Mahmoud", email: "mahmoud@iti.com")

editor1 = Editor.create!(name: "Ahmed Editor")
editor2 = Editor.create!(name: "Ali Editor")

post1 = Post.create!(title: "Rails MVC Guide", body: "Learning Active Record models is awesome.", creator: user1)
post2 = Post.create!(title: "Database Design", body: "Many to Many relationships explained.", creator: user2)

PostEditor.create!(post: post1, editor: editor1)
PostEditor.create!(post: post1, editor: editor2)
PostEditor.create!(post: post2, editor: editor1)

puts " Seeds created successfully! Added #{User.count} Users, #{Post.count} Posts, and #{Editor.count} Editors."
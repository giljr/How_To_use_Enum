# db/seeds.rb

puts "Seeding tasks..."

statuses = [:pending, :in_progress, :completed]
task_number = 1

statuses.each do |status|
  2.times do
    Task.create!(
      title: "Task ##{task_number}",
      status: Task.statuses[status] # Ensures correct integer is stored
    )
    task_number += 1
  end
end

puts "Seeded #{Task.count} tasks!"

# Command-line demo for ARA 4489 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4489"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4489.summary(lang)
puts Ara4489.privacy_note(lang)
puts
puts "== Ideas =="
Ara4489::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4489.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4489.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4489.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4489::Task.new("venue", true), Ara4489::Task.new("cake")]
guests = [Ara4489::Guest.new("Ana", 1, true), Ara4489::Guest.new("Bob", 1)]
moments = [Ara4489::Moment.new("19:00", "arrival"), Ara4489::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4489.tasks_done(tasks)}/#{tasks.size} (#{Ara4489.progress(Ara4489.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4489.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4489.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4489.budget_share(195.5, guests.size)}"
puts Ara4489.retrospective(moments, lang)
puts Ara4489.welcome("Allyson", lang)

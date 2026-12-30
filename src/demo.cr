# Command-line demo for ARA 6119 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara6119"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara6119.summary(lang)
puts Ara6119::FUNC[lang]
puts Ara6119.privacy_note(lang)
puts
puts "== Ideas =="
Ara6119::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara6119.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Leisure notes =="
Ara6119.leisure_notes(lang).each { |note| puts "* #{note}" }
puts
puts "Budget per day (700 over 7 days): #{Ara6119.budget_per_day(700.0, 7)}"
puts "Water for 3h at 31C: #{Ara6119.water_liters(3.0, 31.0)}L"
puts "Trail 9km at 3km/h: #{Ara6119.trail_time_hours(9.0, 3.0)}h"
puts "Sunscreen reapplications in 5h: #{Ara6119.sunscreen_reapplications(5.0)}"
puts "Collection 18/24: #{Ara6119.collection_progress(18, 24)}%"
tasks = [Ara6119::Task.new("bookings", true), Ara6119::Task.new("pack")]
records = [Ara6119::Record.new("beach kit", 1, true), Ara6119::Record.new("documents", 1)]
moments = [Ara6119::Moment.new("09:00", "start"), Ara6119::Moment.new("17:30", "sunset")]
puts "Tasks: #{Ara6119.tasks_done(tasks)}/#{tasks.size}"
puts "Records checked: #{Ara6119.checked_count(records)}/#{records.size}"
puts Ara6119.retrospective(moments, lang)

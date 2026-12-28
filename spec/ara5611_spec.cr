require "spec"
require "../src/ara5611"

describe Ara5611 do
  it "identifies itself in three languages" do
    Ara5611.summary("en").should contain("ARA 5611")
    Ara5611.summary("pt").should contain("ARA 5611")
    Ara5611.summary("es").should contain("ARA 5611")
  end

  it "has ideas in EN, PT and ES" do
    Ara5611::IDEAS.size.should eq(4)
    Ara5611::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5611.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5611::Task.new("a", true), Ara5611::Task.new("b")]
    Ara5611.tasks_done(tasks).should eq(1)
    guests = [Ara5611::Guest.new("Ana", 1, true), Ara5611::Guest.new("Bob", 2)]
    Ara5611.confirmed_count(guests).should eq(1)
    Ara5611.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5611.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5611::Moment.new("20:00", "toast"), Ara5611::Moment.new("19:00", "arrival")]
    Ara5611.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5611.search_ideas("", "en").size.should eq(4)
    Ara5611.privacy_note("en").should contain("device")
    Ara5611.privacy_note("pt").should contain("aparelho")
    Ara5611.privacy_note("es").should contain("dispositivo")
  end
end

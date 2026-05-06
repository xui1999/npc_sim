module Coords
  attr_accessor :x, :y, :char, :show

  def after_init
    self.random_position
    self.show = true
  end

  def random_position
    self.x = rand(self.class.w)
    self.y = rand(self.class.h)
  end

  def in_pos? (x, y)
    return false unless self.show
    self.x == x && self.y == y
  end

  def in_range? (x, y, range)
    return false unless self.show
    (self.x - x).abs <= range && (self.y - y).abs <= range
  end

  def hide
    self.show = false
    self.x = nil
    self.y = nil
  end

  def self.included(base)
    base.extend(ClassMethods)
  end

  module ClassMethods
    attr_accessor :w, :h

    def all
      @all || []
    end
    
    def push(instance)
      @all ||= []
      @all << instance
      instance.after_init
    end
  
    def do(action)
      self.all.each do |npc|
        npc.send(action)
      end
    end
  end
end

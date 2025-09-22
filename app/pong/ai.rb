class PongGame

  attr_reader :center

  def ai_init
    @ai_paddle = @paddles[:left]
  end

  def ai_tick
    ball_x, ball_y = @ball.position
    center_paddle
    if (ball_y > @center)
      @ai_paddle.move(:up)
    else
      @ai_paddle.move(:down)
    end
  end

  def center_paddle
    @center = PADDLE_HEIGHT/2 + @ai_paddle.y
  end
end
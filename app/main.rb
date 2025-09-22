SCENES = %w[game].freeze

%w[constants ball input paddle pong ai].each { |f| require "app/pong/#{f}.rb" }

%w[scenes render].each { |dir| SCENES.each { |f| require "app/pong/#{dir}/#{f}.rb" } }

def tick(args)
  args.state.game ||= PongGame.new(args)
  args.state.game.tick
  #puts args.state.game.ball.angle.to_radians
  #puts args.state.game.ball.position[0] - 2 * PADDLE_WIDTH

 # puts Math.tan(args.state.game.ball.angle.to_radians)

  tangent = Math.tan(args.state.game.ball.angle.to_radians)

  my_angle = args.state.game.ball.angle
  adjacent = args.state.game.ball.position[0] - 2 * PADDLE_WIDTH

  opposite = tangent * adjacent

  collision = args.state.game.ball.position[1] + opposite

  puts collision


  args.outputs.lines << {
    x:  args.state.game.ball.position[0],
    y:  args.state.game.ball.position[1],
    x2: 2 * PADDLE_WIDTH,
    y2: args.state.game.ball.position[1],
    r:  255,
    g:  255,
    b:  255,
    a:  255,
    blendmode_enum: 1
  }

      args.outputs.lines << {
    x:  2 * PADDLE_WIDTH,
    y:  args.state.game.ball.position[1],
    x2: 2 * PADDLE_WIDTH,
    y2: collision,
    r:  255,
    g:  255,
    b:  255,
    a:  255,
    blendmode_enum: 1
  }

        args.outputs.lines << {
    x:  args.state.game.ball.position[0],
    y:  args.state.game.ball.position[1],
    x2: 2 * PADDLE_WIDTH,
    y2: collision,
    r:  255,
    g:  255,
    b:  255,
    a:  255,
    blendmode_enum: 1
  }

end

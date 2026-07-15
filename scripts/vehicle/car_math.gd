extends RefCounted
class_name CarMath

## Pure helpers for arcade car motion (unit-testable).


static func target_speed(throttle: float, max_speed: float, reverse_max_speed: float) -> float:
	if throttle > 0.0:
		return max_speed * throttle
	if throttle < 0.0:
		return reverse_max_speed * throttle
	return 0.0


static func integrate_speed(
	current: float,
	throttle: float,
	max_speed: float,
	reverse_max_speed: float,
	acceleration: float,
	friction: float,
	delta: float,
) -> float:
	var target := target_speed(throttle, max_speed, reverse_max_speed)
	if absf(throttle) > 0.01:
		return move_toward(current, target, acceleration * delta)
	return move_toward(current, 0.0, friction * delta)


static func integrate_facing(
	facing: float,
	steer: float,
	speed: float,
	max_speed: float,
	turn_speed: float,
	min_turn_speed: float,
	delta: float,
) -> float:
	if absf(speed) <= min_turn_speed or absf(steer) <= 0.01:
		return facing
	var turn_scale := clampf(absf(speed) / max_speed, 0.3, 1.0)
	return facing + steer * turn_speed * turn_scale * signf(speed) * delta


static func velocity_from_facing(facing: float, speed: float) -> Vector2:
	return Vector2.RIGHT.rotated(facing) * speed


static func axis_from_bools(positive: bool, negative: bool) -> float:
	var value := 0.0
	if positive:
		value += 1.0
	if negative:
		value -= 1.0
	return clampf(value, -1.0, 1.0)

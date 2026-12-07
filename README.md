# Exponential to Euler form

An educational GNU Octave exercise connecting complex numbers with function design and input validation.

For `a = r + i*b`, Euler's identity gives:

```text
exp(a*x) = exp(r*x) * (cos(b*x) + i*sin(b*x))
```

Here `x` is real. The function formats this identity as text; it is not a symbolic algebra engine or a plotter.

## Quick start

From the repository folder in GNU Octave:

```matlab
addpath('examples');
result = euler_form(3 + 4i);
disp(result);
```

Expected text:

```text
exp((3 + (4)*i)*x) = exp(3*x)*(cos(4*x) + i*sin(4*x))
```

For a real coefficient, `euler_form(2)` returns `exp(2*x)`. Empty values, arrays, strings and nonfinite coefficients are rejected with an explanatory error. A negative imaginary component is supported.

## What this demonstrates

- Splitting a complex scalar into its real and imaginary parts.
- Validating a function argument before calculation.
- Returning a value for later use instead of relying on interactive input.
- Using `sprintf` to construct text.

## Files

| File | Purpose |
| --- | --- |
| [examples/euler_form.m](examples/euler_form.m) | Reviewed function with a matching function name and filename |
| [tests/run_tests.m](tests/run_tests.m) | Checks complex and real inputs, negative imaginary parts and invalid inputs |
| [exp_to_euler.m](exp_to_euler.m) | Original interactive learning version, preserved unchanged |
| [beginner_code_quality_notes.md](beginner_code_quality_notes.md) | Original explanatory notes about outputs and `return` |
| [docs/original-README.md](docs/original-README.md) | Original README |

The original version declares `exp_to_eulers` inside `exp_to_euler.m`; its old calling instructions therefore have a name mismatch. Use `euler_form` above as the runnable entry point. The original notes describe that earlier version.

## Run the checks

```sh
octave --no-gui --quiet tests/run_tests.m
```

No additional Octave packages are required. The reviewed example uses MATLAB-compatible syntax; MATLAB compatibility is not separately verified.

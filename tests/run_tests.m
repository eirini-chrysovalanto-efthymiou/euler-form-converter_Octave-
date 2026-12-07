root = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(root, 'examples'));
assert(strcmp(euler_form(3 + 4i), 'exp((3 + (4)*i)*x) = exp(3*x)*(cos(4*x) + i*sin(4*x))'));
assert(strcmp(euler_form(2), 'exp(2*x)'));
assert(strcmp(euler_form(0), 'exp(0*x)'));
assert(strcmp(euler_form(-2 - 3i), 'exp((-2 + (-3)*i)*x) = exp(-2*x)*(cos(-3*x) + i*sin(-3*x))'));
invalid = {[], [1 2], '3+4i', NaN, Inf, complex(1, Inf)};
for k = 1:numel(invalid)
    rejected = false;
    try
        euler_form(invalid{k});
    catch err
        rejected = strcmp(err.identifier, 'euler_form:InvalidInput');
    end
    assert(rejected);
end
rejected = false;
try
    euler_form();
catch err
    rejected = strcmp(err.identifier, 'euler_form:InvalidInput');
end
assert(rejected);
disp('Euler form checks passed.');

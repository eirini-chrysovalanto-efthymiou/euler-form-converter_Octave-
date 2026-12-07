function result = euler_form(a)
    % EULER_FORM Format exp(a*x) using Euler's identity for real x.
    % The returned text rounds coefficients to six significant digits.
    if nargin ~= 1 || ~isnumeric(a) || ~isscalar(a) || ~isfinite(a)
        error('euler_form:InvalidInput', 'Provide one finite numeric scalar.');
    end
    r = real(a);
    b = imag(a);
    if b == 0
        result = sprintf('exp(%.6g*x)', r);
    else
        result = sprintf('exp((%.6g + (%.6g)*i)*x) = exp(%.6g*x)*(cos(%.6g*x) + i*sin(%.6g*x))', ...
            r, b, r, b, b);
    end
end

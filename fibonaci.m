%recursive fibonaci function

function result = fibonaci(n)
    if n > 1
        result = fibonaci(n-1) + fibonaci(n-2);
    else
        result = 1;
    end
end


classdef TestCalcolaMedia < matlab.unittest.TestCase
% Gli stessi tre test sono eseguiti separatamente su alfa e beta.
    methods (Test)
        function vettoreRiga(testCase)
            testCase.verifyEqual(calcolaMedia([2, 4, 6]), 4);
        end

        function vettoreColonna(testCase)
            testCase.verifyEqual(calcolaMedia([2; 4; 6]), 4);
        end

        function singoloNumero(testCase)
            testCase.verifyEqual(calcolaMedia(5), 5);
        end
    end
end

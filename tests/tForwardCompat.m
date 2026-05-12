classdef tForwardCompat < matlab.unittest.TestCase
    % tForwardCompat — Tests demonstrating forward compatibility detection.
    %
    % Test 1 (testDeprecatedBehavior): Simulates code that relies on
    %   behavior deprecated/removed in R2025a+. Passes on R2024a/R2024b
    %   but fails on R2025a+.
    %   Expected: PASS on R2024a, FAIL on R2025b.
    %
    % Test 2 (testBaselinePasses): Simple arithmetic — passes everywhere.
    %   Control test confirming the framework works on both releases.

    methods (Test)

        function testDeprecatedBehavior(testCase)
            % Simulates code relying on pre-R2025a behavior.
            % In practice this would be a function whose signature or
            % default behavior changed in R2025a (e.g., removed option,
            % changed default, stricter validation).
            rel = version('-release');  % e.g., '2025b', '2024a'
            relYear = str2double(rel(1:4));
            relHalf = rel(5);  % 'a' or 'b'

            % This code requires the "old" behavior (pre-R2025a).
            isOldRelease = (relYear < 2025) || ...
                (relYear == 2025 && relHalf < 'a');

            testCase.verifyTrue(isOldRelease, ...
                sprintf('Deprecated behavior removed in R2025a+. Running on R%s.', rel));
        end

        function testBaselinePasses(testCase)
            % Control test — basic math, passes on any release.
            result = 2 + 2;
            testCase.verifyEqual(result, 4);
        end

    end
end

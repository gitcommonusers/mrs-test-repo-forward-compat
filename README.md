# mrs-test-repo-forward-compat

Test repository for MRT CT-2: Detect forward compatibility issues.

## Purpose

Contains tests that simulate code relying on behavior deprecated or removed
in R2025a+. When run across multiple releases:

- **R2024a**: `testDeprecatedBehavior` passes (old behavior still present)
- **R2025b**: `testDeprecatedBehavior` fails (behavior removed/changed)
- **Both**: `testBaselinePasses` passes (control)

## Structure

```
tests/
  tForwardCompat.m    % matlab.unittest.TestCase with 2 tests
```

## Usage with MRT

```matlab
m = mrs.mrt(Url="https://github.com/gitcommonusers/mrs-test-repo-forward-compat.git", ...
    Releases="R2025b,R2024a");
r = m.run();
% Expected: r.R2024a.Passed == true, r.R2025b.Passed == false
```

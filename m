From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarr: 5.0.0.2997 -> 5.0.0.3190
Date: Wed, 23 Dec 2026 19:30:36 +0000
Message-ID: <602958.c8005985224@nixpkgs.nixlore.dev>
In-Reply-To: <602958@nixpkgs.nixlore.dev>
References: <602958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602958#issuecomment-8005985224
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602958`
Commit: `76852838556cec08a6b464b9be220565e217c298`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- sonarr

---

sonarr
<pre>  Passed equal_operand [1 ms]
  Passed equal_operand_false [&lt; 1 ms]
  Passed greater_operand [&lt; 1 ms]
  Passed Icomparer_greater_test(6,0,0) [&lt; 1 ms]
  Passed Icomparer_greater_test(5,1,0) [&lt; 1 ms]
  Passed Icomparer_greater_test(5,0,1) [&lt; 1 ms]
  Passed Icomparer_lesser_test(4,5,5) [&lt; 1 ms]
  Passed Icomparer_lesser_test(5,4,5) [&lt; 1 ms]
  Passed Icomparer_lesser_test(5,5,4) [&lt; 1 ms]
  Passed lesser_operand [&lt; 1 ms]
  Passed not_equal_operand_false [&lt; 1 ms]
  Passed not_equal_operand_true [&lt; 1 ms]

Test Run Failed.
Total tests: 5825
     Passed: 5797
     Failed: 1
    Skipped: 27
 Total time: 4.8337 Minutes
VSTEST_ARTIFACTS_DIRECTORY environment variable was not found, falling back to a user-private temporary directory. This is most likely caused by an outdated Microsoft.NET.Test.Sdk package reference in the test project.</pre>

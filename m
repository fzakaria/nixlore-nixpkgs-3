From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.autologging: init at 1.2.1
Date: Wed, 07 Nov 2018 16:15:47 +0000
Message-ID: <49828.c436680335@nixpkgs.nixlore.dev>
In-Reply-To: <49828@nixpkgs.nixlore.dev>
References: <49828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49828#issuecomment-436680335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49828&attempt_id=f1032088-3e5b-4917-a8da-dceb79074d2d)

Attempted: pythonPackages.autologging, python3Packages.autologging

Partial log (click to expand)
```
test_nested_function_trace_records_when_log_disabled (test.functest_logged_and_traced.LoggedAndTracedFunctionFunctionalTest) ... ok
test_classmethod_generator (test.functest_traced_generator.TracedGeneratorFunctionalTest) ... ok
test_method_generator (test.functest_traced_generator.TracedGeneratorFunctionalTest) ... ok
test_staticmethod_generator (test.functest_traced_generator.TracedGeneratorFunctionalTest) ... ok
test_traced_function_generator (test.functest_traced_generator.TracedGeneratorFunctionalTest) ... ok

----------------------------------------------------------------------
Ran 142 tests in 0.028s

OK
```

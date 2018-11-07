From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.autologging: init at 1.2.1
Date: Wed, 07 Nov 2018 16:15:50 +0000
Message-ID: <49828.c436680356@nixpkgs.nixlore.dev>
In-Reply-To: <49828@nixpkgs.nixlore.dev>
References: <49828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49828#issuecomment-436680356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49828&attempt_id=4b2e316d-9e1e-430b-b084-a6a7b87f2286)

Attempted: pythonPackages.autologging, python3Packages.autologging

Partial log (click to expand)
```
test_nested_function_trace_records_when_log_disabled (test.functest_logged_and_traced.LoggedAndTracedFunctionFunctionalTest) ... ok
test_classmethod_generator (test.functest_traced_generator.TracedGeneratorFunctionalTest) ... ok
test_method_generator (test.functest_traced_generator.TracedGeneratorFunctionalTest) ... ok
test_staticmethod_generator (test.functest_traced_generator.TracedGeneratorFunctionalTest) ... ok
test_traced_function_generator (test.functest_traced_generator.TracedGeneratorFunctionalTest) ... ok

----------------------------------------------------------------------
Ran 142 tests in 0.048s

OK
```

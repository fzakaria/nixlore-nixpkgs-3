From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-google-auth: init at 0.0.29
Date: Thu, 29 Nov 2018 15:06:41 +0000
Message-ID: <50863.c442866755@nixpkgs.nixlore.dev>
In-Reply-To: <50863@nixpkgs.nixlore.dev>
References: <50863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50863#issuecomment-442866755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50863&attempt_id=ca400000-7af6-4370-b77c-be0aa5adcca2)

Attempted: aws-google-auth

Partial log (click to expand)
```
test_get_password_when_tty (aws_google_auth.tests.test_util.TestUtilMethods) ... ok
test_unicode_to_string_if_needed (aws_google_auth.tests.test_util.TestUtilMethods) ... ok
test_unicode_to_string_if_needed_python_2 (aws_google_auth.tests.test_util.TestUtilMethods) ... ok
test_unicode_to_string_if_needed_python_3 (aws_google_auth.tests.test_util.TestUtilMethods) ... ok

----------------------------------------------------------------------
Ran 96 tests in 1.254s

OK
/nix/store/63l2xb3m4mxspm4fs1r58697cq5md1gn-aws-google-auth-0.0.29
```

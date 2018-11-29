From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-google-auth: init at 0.0.29
Date: Thu, 29 Nov 2018 15:16:53 +0000
Message-ID: <50863.c442870593@nixpkgs.nixlore.dev>
In-Reply-To: <50863@nixpkgs.nixlore.dev>
References: <50863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50863#issuecomment-442870593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50863&attempt_id=4cb4bf43-483c-49f0-b3b2-de3d7f40ff76)

Attempted: aws-google-auth

Partial log (click to expand)
```
test_get_password_when_tty (aws_google_auth.tests.test_util.TestUtilMethods) ... ok
test_unicode_to_string_if_needed (aws_google_auth.tests.test_util.TestUtilMethods) ... ok
test_unicode_to_string_if_needed_python_2 (aws_google_auth.tests.test_util.TestUtilMethods) ... ok
test_unicode_to_string_if_needed_python_3 (aws_google_auth.tests.test_util.TestUtilMethods) ... ok

----------------------------------------------------------------------
Ran 96 tests in 1.587s

OK
/nix/store/z6ghavpiayrxa70y861rdwmfm955q9xx-aws-google-auth-0.0.29
```

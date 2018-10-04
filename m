From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpplint: init at 1.3.0
Date: Thu, 04 Oct 2018 01:48:16 +0000
Message-ID: <47836.c426858775@nixpkgs.nixlore.dev>
In-Reply-To: <47836@nixpkgs.nixlore.dev>
References: <47836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47836#issuecomment-426858775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47836&attempt_id=b6245afd-cf09-4941-b5e5-c5a7c05a3b79)

Attempted: cpplint

Partial log (click to expand)
```
wrapping `/nix/store/f7n505ihj5d1k954n3b8f3fqz76iaw74-cpplint-1.3.0/bin/cpplint'...
running install tests
................................................................................/cpplint_unittest.py:96: DeprecationWarning: Please use assertTrue instead.
  ' which is not in _ERROR_CATEGORIES' % (message, category))
........................................................................................................
----------------------------------------------------------------------
Ran 183 tests in 1.747s

OK
/nix/store/f7n505ihj5d1k954n3b8f3fqz76iaw74-cpplint-1.3.0
```

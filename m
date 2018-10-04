From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpplint: init at 1.3.0
Date: Thu, 04 Oct 2018 01:48:51 +0000
Message-ID: <47836.c426858865@nixpkgs.nixlore.dev>
In-Reply-To: <47836@nixpkgs.nixlore.dev>
References: <47836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47836#issuecomment-426858865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47836&attempt_id=7a8c267d-8deb-42b3-b817-d817eb2bb133)

Attempted: cpplint

Partial log (click to expand)
```
wrapping `/nix/store/mcpr6rl1v86l8axm2fzk7ka5jjcrn21m-cpplint-1.3.0/bin/cpplint'...
running install tests
................................................................................/cpplint_unittest.py:96: DeprecationWarning: Please use assertTrue instead.
  ' which is not in _ERROR_CATEGORIES' % (message, category))
........................................................................................................
----------------------------------------------------------------------
Ran 183 tests in 0.849s

OK
/nix/store/mcpr6rl1v86l8axm2fzk7ka5jjcrn21m-cpplint-1.3.0
```

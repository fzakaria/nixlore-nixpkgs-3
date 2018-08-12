From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updates pywal to version 3.1.0
Date: Sun, 12 Aug 2018 09:06:29 +0000
Message-ID: <44924.c412329194@nixpkgs.nixlore.dev>
In-Reply-To: <44924@nixpkgs.nixlore.dev>
References: <44924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44924#issuecomment-412329194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44924&attempt_id=02963a4a-7171-4e8f-99d6-ccbe9a1b6a6b)

Attempted: pywal

Partial log (click to expand)
```
> Generate a colorscheme. ... ok
test_gen_colors_fail (tests.test_colors.TestGenColors)
> Generate a colorscheme and fail. ... ERROR:root:Imagemagick couldn't generate a palette.
ERROR:root:Try a different image or backend.
ok

----------------------------------------------------------------------
Ran 29 tests in 0.539s

OK
```

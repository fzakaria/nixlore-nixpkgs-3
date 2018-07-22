From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustracer: 2.0.12 -> 2.0.14
Date: Sun, 22 Jul 2018 06:29:38 +0000
Message-ID: <43947.c406844513@nixpkgs.nixlore.dev>
In-Reply-To: <43947@nixpkgs.nixlore.dev>
References: <43947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43947#issuecomment-406844513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43947&attempt_id=2003fd31-4ec8-48c2-9410-736077afd69e)

Attempted: rustracer

Partial log (click to expand)
```
    update_again
    update_invalid_toolchain
    update_no_manifest

test result: FAILED. 0 passed; 19 failed; 0 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '--test cli-exact'
builder for '/nix/store/8w9xc0km8wp86ig3x8a4a81vy3srj320-rustup-1.11.0.drv' failed with exit code 101
cannot build derivation '/nix/store/28qb1jqz9gvjggwprs9qddhwvyfznqck-racer-2.0.14.drv': 1 dependencies couldn't be built
error: build of '/nix/store/28qb1jqz9gvjggwprs9qddhwvyfznqck-racer-2.0.14.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.13.0 -> 1.15.0
Date: Thu, 29 Nov 2018 17:55:46 +0000
Message-ID: <51136.c442930941@nixpkgs.nixlore.dev>
In-Reply-To: <51136@nixpkgs.nixlore.dev>
References: <51136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51136#issuecomment-442930941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51136&attempt_id=e7f9df5c-401f-40e4-9c73-26a78de14c07)

Attempted: rustup

Partial log (click to expand)
```
    update
    update_again
    update_invalid_toolchain
    update_no_manifest

test result: FAILED. 0 passed; 19 failed; 0 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '--test cli-exact'
builder for '/nix/store/x3dc3c3qad20pzkf65ivnffmr9yybm8d-rustup-1.15.0.drv' failed with exit code 101
error: build of '/nix/store/x3dc3c3qad20pzkf65ivnffmr9yybm8d-rustup-1.15.0.drv' failed
```

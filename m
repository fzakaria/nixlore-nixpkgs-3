From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.11.0 -> 1.13.0
Date: Sun, 22 Jul 2018 10:55:51 +0000
Message-ID: <43962.c406857317@nixpkgs.nixlore.dev>
In-Reply-To: <43962@nixpkgs.nixlore.dev>
References: <43962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43962#issuecomment-406857317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43962&attempt_id=a3096320-9ac2-42d5-ab6f-89a6313d80f6)

Attempted: rustup

Partial log (click to expand)
```
    update
    update_again
    update_invalid_toolchain
    update_no_manifest

test result: FAILED. 0 passed; 19 failed; 0 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '--test cli-exact'
builder for '/nix/store/ypwizgbm77xk2a1dfhdlbm11l9cljm33-rustup-1.13.0.drv' failed with exit code 101
error: build of '/nix/store/ypwizgbm77xk2a1dfhdlbm11l9cljm33-rustup-1.13.0.drv' failed
```

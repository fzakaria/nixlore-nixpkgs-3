From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.21.3 -> 0.22.1
Date: Tue, 29 May 2018 19:42:28 +0000
Message-ID: <41107.c392917555@nixpkgs.nixlore.dev>
In-Reply-To: <41107@nixpkgs.nixlore.dev>
References: <41107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41107#issuecomment-392917555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41107&attempt_id=5ef37a43-2c02-401c-924c-595fed6e4211)

Attempted: pony-stable

The following builds were skipped because they don't evaluate on x86_64-darwin: pony

Partial log (click to expand)
```
ponyc  stable -o build/release
Building builtin -> /nix/store/df3v6z22l1rkb793hhpgi1c43gabn4ym-ponyc-0.22.1/lib/pony/0.22.1/packages/builtin
Building stable -> /private/tmp/nix-build-pony-stable-0.1.1.drv-0/source/stable
Error:
/private/tmp/nix-build-pony-stable-0.1.1.drv-0/source/stable/main.pony:52:15: syntax error: expected ) after (
  fun command("fetch", _) =>
              ^
make: *** [Makefile:41: build/release/stable] Error 255
builder for '/nix/store/ri1qpjlzldj40hmpp90cwblc4z2brvij-pony-stable-0.1.1.drv' failed with exit code 2
error: build of '/nix/store/ri1qpjlzldj40hmpp90cwblc4z2brvij-pony-stable-0.1.1.drv' failed
```

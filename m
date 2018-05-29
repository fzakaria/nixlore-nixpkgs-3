From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.21.3 -> 0.22.1
Date: Tue, 29 May 2018 19:42:33 +0000
Message-ID: <41107.c392917585@nixpkgs.nixlore.dev>
In-Reply-To: <41107@nixpkgs.nixlore.dev>
References: <41107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41107#issuecomment-392917585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41107&attempt_id=271966bf-058f-4a31-85c8-e0797ac7e995)

Attempted: pony-stable

The following builds were skipped because they don't evaluate on x86_64-linux: pony

Partial log (click to expand)
```
ponyc  stable -o build/release
Building builtin -> /nix/store/n9mbjyfbadyv0b1di5lr28pb8x2m8hmk-ponyc-0.22.1/lib/pony/0.22.1/packages/builtin
Building stable -> /build/source/stable
Error:
/build/source/stable/main.pony:52:15: syntax error: expected ) after (
  fun command("fetch", _) =>
              ^
make: *** [Makefile:41: build/release/stable] Error 255
builder for '/nix/store/y4sr9wvqfrlq4628vwr418dhkxwahzws-pony-stable-0.1.1.drv' failed with exit code 2
error: build of '/nix/store/y4sr9wvqfrlq4628vwr418dhkxwahzws-pony-stable-0.1.1.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creduce: 2.7.0 -> 2.8.0
Date: Sun, 15 Jul 2018 06:32:52 +0000
Message-ID: <43557.c405070716@nixpkgs.nixlore.dev>
In-Reply-To: <43557@nixpkgs.nixlore.dev>
References: <43557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43557#issuecomment-405070716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43557&attempt_id=1059546a-6212-412b-9727-35fd8999da5b)

Attempted: creduce

Partial log (click to expand)
```
shrinking /nix/store/7bnr3nv0diykj0f3jv9rjvbjicwzwlsx-creduce-2.8.0/libexec/clex
shrinking /nix/store/7bnr3nv0diykj0f3jv9rjvbjicwzwlsx-creduce-2.8.0/libexec/clang_delta
shrinking /nix/store/7bnr3nv0diykj0f3jv9rjvbjicwzwlsx-creduce-2.8.0/libexec/unifdef
shrinking /nix/store/7bnr3nv0diykj0f3jv9rjvbjicwzwlsx-creduce-2.8.0/libexec/topformflat
shrinking /nix/store/7bnr3nv0diykj0f3jv9rjvbjicwzwlsx-creduce-2.8.0/libexec/strlex
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7bnr3nv0diykj0f3jv9rjvbjicwzwlsx-creduce-2.8.0/libexec  /nix/store/7bnr3nv0diykj0f3jv9rjvbjicwzwlsx-creduce-2.8.0/bin 
patching script interpreter paths in /nix/store/7bnr3nv0diykj0f3jv9rjvbjicwzwlsx-creduce-2.8.0
checking for references to /tmp/nix-build-creduce-2.8.0.drv-0 in /nix/store/7bnr3nv0diykj0f3jv9rjvbjicwzwlsx-creduce-2.8.0...
/nix/store/7bnr3nv0diykj0f3jv9rjvbjicwzwlsx-creduce-2.8.0
```

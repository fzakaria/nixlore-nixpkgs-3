From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbatticon: 1.6.7 -> 1.6.8
Date: Wed, 11 Apr 2018 10:02:59 +0000
Message-ID: <38747.c380398272@nixpkgs.nixlore.dev>
In-Reply-To: <38747@nixpkgs.nixlore.dev>
References: <38747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38747#issuecomment-380398272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38747&attempt_id=6366f42a-2869-4b9a-9abd-6bb386c2c221)

Attempted: cbatticon

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b9f5y9awpbx1m193hrb57bwv70xg08cb-cbatticon-1.6.8
shrinking /nix/store/b9f5y9awpbx1m193hrb57bwv70xg08cb-cbatticon-1.6.8/bin/cbatticon
gzipping man pages under /nix/store/b9f5y9awpbx1m193hrb57bwv70xg08cb-cbatticon-1.6.8/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b9f5y9awpbx1m193hrb57bwv70xg08cb-cbatticon-1.6.8/bin
patching script interpreter paths in /nix/store/b9f5y9awpbx1m193hrb57bwv70xg08cb-cbatticon-1.6.8
checking for references to /tmp/nix-build-cbatticon-1.6.8.drv-0 in /nix/store/b9f5y9awpbx1m193hrb57bwv70xg08cb-cbatticon-1.6.8...
/nix/store/b9f5y9awpbx1m193hrb57bwv70xg08cb-cbatticon-1.6.8
```

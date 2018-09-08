From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chessx: fix build
Date: Sat, 08 Sep 2018 10:30:59 +0000
Message-ID: <46359.c419630515@nixpkgs.nixlore.dev>
In-Reply-To: <46359@nixpkgs.nixlore.dev>
References: <46359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46359#issuecomment-419630515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46359&attempt_id=724e2209-4ac8-4d94-a5b8-309620ef09a5)

Attempted: chessx

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0qfp2k5616ssjnchyg8naif3hgci3y5y-chessx-1.4.6
shrinking /nix/store/0qfp2k5616ssjnchyg8naif3hgci3y5y-chessx-1.4.6/bin/.chessx-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0qfp2k5616ssjnchyg8naif3hgci3y5y-chessx-1.4.6/bin
patching script interpreter paths in /nix/store/0qfp2k5616ssjnchyg8naif3hgci3y5y-chessx-1.4.6
checking for references to /build in /nix/store/0qfp2k5616ssjnchyg8naif3hgci3y5y-chessx-1.4.6...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/0qfp2k5616ssjnchyg8naif3hgci3y5y-chessx-1.4.6
```

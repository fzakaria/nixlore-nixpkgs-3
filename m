From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiawatha: 10.8.1 -> 10.8.3
Date: Sat, 10 Nov 2018 02:26:51 +0000
Message-ID: <50104.c437551273@nixpkgs.nixlore.dev>
In-Reply-To: <50104@nixpkgs.nixlore.dev>
References: <50104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50104#issuecomment-437551273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50104&attempt_id=dbbe56bc-d024-4d7d-aed6-97722fd46148)

Attempted: hiawatha

Partial log (click to expand)
```
shrinking /nix/store/xa8nia77jar0p2mf0xbrix8k5bvl4mij-hiawatha-10.8.3/sbin/cgi-wrapper
shrinking /nix/store/xa8nia77jar0p2mf0xbrix8k5bvl4mij-hiawatha-10.8.3/sbin/wigwam
shrinking /nix/store/xa8nia77jar0p2mf0xbrix8k5bvl4mij-hiawatha-10.8.3/sbin/hiawatha
gzipping man pages under /nix/store/xa8nia77jar0p2mf0xbrix8k5bvl4mij-hiawatha-10.8.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xa8nia77jar0p2mf0xbrix8k5bvl4mij-hiawatha-10.8.3/bin  /nix/store/xa8nia77jar0p2mf0xbrix8k5bvl4mij-hiawatha-10.8.3/sbin
patching script interpreter paths in /nix/store/xa8nia77jar0p2mf0xbrix8k5bvl4mij-hiawatha-10.8.3
checking for references to /build in /nix/store/xa8nia77jar0p2mf0xbrix8k5bvl4mij-hiawatha-10.8.3...
moving /nix/store/xa8nia77jar0p2mf0xbrix8k5bvl4mij-hiawatha-10.8.3/sbin/* to /nix/store/xa8nia77jar0p2mf0xbrix8k5bvl4mij-hiawatha-10.8.3/bin
/nix/store/xa8nia77jar0p2mf0xbrix8k5bvl4mij-hiawatha-10.8.3
```

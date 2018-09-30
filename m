From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-mapnik: Fix build
Date: Sun, 30 Sep 2018 15:20:49 +0000
Message-ID: <47557.c425728438@nixpkgs.nixlore.dev>
In-Reply-To: <47557@nixpkgs.nixlore.dev>
References: <47557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47557#issuecomment-425728438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47557&attempt_id=9ed0e021-a86e-4a84-ae4c-b7e62c1d76db)

Attempted: python2Packages.python-mapnik, python3Packages.python-mapnik

Partial log (click to expand)
```
Installing collected packages: mapnik
Successfully installed mapnik-0.1
/private/tmp/nix-build-python3.6-python-mapnik-3.0.16.drv-0/source
glibPreFixupPhase
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rp45vvv4im677k3lfh548qk2aiarqz6v-python3.6-python-mapnik-3.0.16/lib
patching script interpreter paths in /nix/store/rp45vvv4im677k3lfh548qk2aiarqz6v-python3.6-python-mapnik-3.0.16
/nix/store/q4zmw6s55932q6y39zn7axb79hip4izm-python2.7-python-mapnik-3.0.16
/nix/store/rp45vvv4im677k3lfh548qk2aiarqz6v-python3.6-python-mapnik-3.0.16
```

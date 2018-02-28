From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.9.3 -> 2.9.4
Date: Wed, 28 Feb 2018 02:47:44 +0000
Message-ID: <35952.c369103104@nixpkgs.nixlore.dev>
In-Reply-To: <35952@nixpkgs.nixlore.dev>
References: <35952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35952#issuecomment-369103104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35952&attempt_id=ca8a7b93-d63e-4d21-be5f-769aab492c1e)

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-pari-2.9.4.drv-0/pari-2.9.4'
make[1]: Entering directory '/private/tmp/nix-build-pari-2.9.4.drv-0/pari-2.9.4/doc'
make[1]: Leaving directory '/private/tmp/nix-build-pari-2.9.4.drv-0/pari-2.9.4/doc'
post-installation fixup
gzipping man pages under /nix/store/mfm0qmh2lyi12j2d92l2li8yb2vf962i-pari-2.9.4/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mfm0qmh2lyi12j2d92l2li8yb2vf962i-pari-2.9.4/lib  /nix/store/mfm0qmh2lyi12j2d92l2li8yb2vf962i-pari-2.9.4/bin
patching script interpreter paths in /nix/store/mfm0qmh2lyi12j2d92l2li8yb2vf962i-pari-2.9.4
/nix/store/mfm0qmh2lyi12j2d92l2li8yb2vf962i-pari-2.9.4/share/pari/misc/gpflog: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/mfm0qmh2lyi12j2d92l2li8yb2vf962i-pari-2.9.4/share/pari/misc/xgp: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
```

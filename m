From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.6.23 -> 0.6.32
Date: Tue, 27 Feb 2018 06:06:53 +0000
Message-ID: <35805.c368758241@nixpkgs.nixlore.dev>
In-Reply-To: <35805@nixpkgs.nixlore.dev>
References: <35805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35805#issuecomment-368758241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35805&attempt_id=1e1ad619-6bfe-480f-b916-ba9f9e4be9bd)

Partial log (click to expand)
```
shrinking /nix/store/z19rz030kl2vc1sgmcqmjblwmcb4n190-libsolv-0.6.32/lib64/libsolvext.so.0
shrinking /nix/store/z19rz030kl2vc1sgmcqmjblwmcb4n190-libsolv-0.6.32/lib64/libsolv.so.0
gzipping man pages under /nix/store/z19rz030kl2vc1sgmcqmjblwmcb4n190-libsolv-0.6.32/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z19rz030kl2vc1sgmcqmjblwmcb4n190-libsolv-0.6.32/lib64  /nix/store/z19rz030kl2vc1sgmcqmjblwmcb4n190-libsolv-0.6.32/bin 
/nix/store/z19rz030kl2vc1sgmcqmjblwmcb4n190-libsolv-0.6.32
patching script interpreter paths in /nix/store/z19rz030kl2vc1sgmcqmjblwmcb4n190-libsolv-0.6.32
/nix/store/z19rz030kl2vc1sgmcqmjblwmcb4n190-libsolv-0.6.32/bin/repo2solv.sh: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-libsolv-0.6.32.drv-0 in /nix/store/z19rz030kl2vc1sgmcqmjblwmcb4n190-libsolv-0.6.32...
moving /nix/store/z19rz030kl2vc1sgmcqmjblwmcb4n190-libsolv-0.6.32/lib64/* to /nix/store/z19rz030kl2vc1sgmcqmjblwmcb4n190-libsolv-0.6.32/lib
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softhsm: 2.3.0 -> 2.4.0
Date: Fri, 09 Mar 2018 20:53:01 +0000
Message-ID: <36692.c371941876@nixpkgs.nixlore.dev>
In-Reply-To: <36692@nixpkgs.nixlore.dev>
References: <36692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36692#issuecomment-371941876
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36692&attempt_id=48c552d4-cac4-407e-a1fe-8866e80b6914)

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-softhsm-2.4.0.drv-0/softhsm-2.4.0'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Leaving directory '/private/tmp/nix-build-softhsm-2.4.0.drv-0/softhsm-2.4.0'
/nix/store/znab71b2i59fi3m7h1y2qijq056g9804-softhsm-2.4.0
make[1]: Leaving directory '/private/tmp/nix-build-softhsm-2.4.0.drv-0/softhsm-2.4.0'
post-installation fixup
gzipping man pages under /nix/store/znab71b2i59fi3m7h1y2qijq056g9804-softhsm-2.4.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/znab71b2i59fi3m7h1y2qijq056g9804-softhsm-2.4.0/lib  /nix/store/znab71b2i59fi3m7h1y2qijq056g9804-softhsm-2.4.0/bin
patching script interpreter paths in /nix/store/znab71b2i59fi3m7h1y2qijq056g9804-softhsm-2.4.0
```

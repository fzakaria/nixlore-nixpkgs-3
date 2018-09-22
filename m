From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio-limesdr: init at 1.0.0-RC
Date: Sat, 22 Sep 2018 23:59:57 +0000
Message-ID: <47176.c423781670@nixpkgs.nixlore.dev>
In-Reply-To: <47176@nixpkgs.nixlore.dev>
References: <47176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47176#issuecomment-423781670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47176&attempt_id=6e2cf9fe-4fdf-4190-9144-4d588ad043a0)

Attempted: gnuradio-limesdr

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nw87lmp1l4nx08ngg892dwc5cxzyd637-gnuradio-limesdr-1.0.0-RC
shrinking /nix/store/nw87lmp1l4nx08ngg892dwc5cxzyd637-gnuradio-limesdr-1.0.0-RC/lib/python2.7/site-packages/limesdr/_limesdr_swig.so
shrinking /nix/store/nw87lmp1l4nx08ngg892dwc5cxzyd637-gnuradio-limesdr-1.0.0-RC/lib/libgnuradio-limesdr.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nw87lmp1l4nx08ngg892dwc5cxzyd637-gnuradio-limesdr-1.0.0-RC/lib
patching script interpreter paths in /nix/store/nw87lmp1l4nx08ngg892dwc5cxzyd637-gnuradio-limesdr-1.0.0-RC
checking for references to /build in /nix/store/nw87lmp1l4nx08ngg892dwc5cxzyd637-gnuradio-limesdr-1.0.0-RC...
/nix/store/nw87lmp1l4nx08ngg892dwc5cxzyd637-gnuradio-limesdr-1.0.0-RC
```

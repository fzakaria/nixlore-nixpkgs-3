From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.28.0 -> 1.28.1
Date: Thu, 22 Feb 2018 21:05:59 +0000
Message-ID: <35363.c367821961@nixpkgs.nixlore.dev>
In-Reply-To: <35363@nixpkgs.nixlore.dev>
References: <35363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35363#issuecomment-367821961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35363&attempt_id=b2f43e23-6454-4efb-ae84-c0e3e42f0977)

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6mn4895gsmmnz3ayf5br4cbkik8xnb33-busybox-1.28.1
shrinking /nix/store/6mn4895gsmmnz3ayf5br4cbkik8xnb33-busybox-1.28.1/bin/busybox
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6mn4895gsmmnz3ayf5br4cbkik8xnb33-busybox-1.28.1/bin  /nix/store/6mn4895gsmmnz3ayf5br4cbkik8xnb33-busybox-1.28.1/sbin 
patching script interpreter paths in /nix/store/6mn4895gsmmnz3ayf5br4cbkik8xnb33-busybox-1.28.1
checking for references to /tmp/nix-build-busybox-1.28.1.drv-0 in /nix/store/6mn4895gsmmnz3ayf5br4cbkik8xnb33-busybox-1.28.1...
moving /nix/store/6mn4895gsmmnz3ayf5br4cbkik8xnb33-busybox-1.28.1/sbin/* to /nix/store/6mn4895gsmmnz3ayf5br4cbkik8xnb33-busybox-1.28.1/bin
/nix/store/6mn4895gsmmnz3ayf5br4cbkik8xnb33-busybox-1.28.1
```

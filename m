From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batctl: 2018.1 -> 2018.2
Date: Sun, 22 Jul 2018 04:05:31 +0000
Message-ID: <43952.c406839537@nixpkgs.nixlore.dev>
In-Reply-To: <43952@nixpkgs.nixlore.dev>
References: <43952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43952#issuecomment-406839537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43952&attempt_id=4fe2ee43-2a76-444d-a8a9-6bce7ccbb309)

Attempted: batctl

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pcyg87v9368j1slcmvvwsjpqblvmidlb-batctl-2018.2
shrinking /nix/store/pcyg87v9368j1slcmvvwsjpqblvmidlb-batctl-2018.2/sbin/batctl
gzipping man pages under /nix/store/pcyg87v9368j1slcmvvwsjpqblvmidlb-batctl-2018.2/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pcyg87v9368j1slcmvvwsjpqblvmidlb-batctl-2018.2/sbin
patching script interpreter paths in /nix/store/pcyg87v9368j1slcmvvwsjpqblvmidlb-batctl-2018.2
checking for references to /build in /nix/store/pcyg87v9368j1slcmvvwsjpqblvmidlb-batctl-2018.2...
moving /nix/store/pcyg87v9368j1slcmvvwsjpqblvmidlb-batctl-2018.2/sbin/* to /nix/store/pcyg87v9368j1slcmvvwsjpqblvmidlb-batctl-2018.2/bin
/nix/store/pcyg87v9368j1slcmvvwsjpqblvmidlb-batctl-2018.2
```

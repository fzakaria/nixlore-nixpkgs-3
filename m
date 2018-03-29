From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oidentd: 2.0.8 -> 2.2.2
Date: Thu, 29 Mar 2018 19:30:06 +0000
Message-ID: <38064.c377346562@nixpkgs.nixlore.dev>
In-Reply-To: <38064@nixpkgs.nixlore.dev>
References: <38064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38064#issuecomment-377346562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38064&attempt_id=34133ae4-92c0-4e1c-bc72-e8696ed19bfe)

Attempted: oidentd

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7r3xgxdd8qmnf4k8bsqpzlbv4v21lfcs-oidentd-2.2.2
shrinking /nix/store/7r3xgxdd8qmnf4k8bsqpzlbv4v21lfcs-oidentd-2.2.2/sbin/oidentd
gzipping man pages under /nix/store/7r3xgxdd8qmnf4k8bsqpzlbv4v21lfcs-oidentd-2.2.2/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7r3xgxdd8qmnf4k8bsqpzlbv4v21lfcs-oidentd-2.2.2/sbin
patching script interpreter paths in /nix/store/7r3xgxdd8qmnf4k8bsqpzlbv4v21lfcs-oidentd-2.2.2
checking for references to /build in /nix/store/7r3xgxdd8qmnf4k8bsqpzlbv4v21lfcs-oidentd-2.2.2...
moving /nix/store/7r3xgxdd8qmnf4k8bsqpzlbv4v21lfcs-oidentd-2.2.2/sbin/* to /nix/store/7r3xgxdd8qmnf4k8bsqpzlbv4v21lfcs-oidentd-2.2.2/bin
/nix/store/7r3xgxdd8qmnf4k8bsqpzlbv4v21lfcs-oidentd-2.2.2
```

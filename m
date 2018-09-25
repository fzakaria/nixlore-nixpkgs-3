From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batctl: 2018.2 -> 2018.3
Date: Tue, 25 Sep 2018 15:39:18 +0000
Message-ID: <47341.c424394311@nixpkgs.nixlore.dev>
In-Reply-To: <47341@nixpkgs.nixlore.dev>
References: <47341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47341#issuecomment-424394311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47341&attempt_id=4a8b04bd-a35d-4d1f-b816-ea42b9f21d1a)

Attempted: batctl

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bhvmfhr4xy27r4bi9nhca2nwchq4shzn-batctl-2018.3
shrinking /nix/store/bhvmfhr4xy27r4bi9nhca2nwchq4shzn-batctl-2018.3/sbin/batctl
gzipping man pages under /nix/store/bhvmfhr4xy27r4bi9nhca2nwchq4shzn-batctl-2018.3/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bhvmfhr4xy27r4bi9nhca2nwchq4shzn-batctl-2018.3/sbin
patching script interpreter paths in /nix/store/bhvmfhr4xy27r4bi9nhca2nwchq4shzn-batctl-2018.3
checking for references to /build in /nix/store/bhvmfhr4xy27r4bi9nhca2nwchq4shzn-batctl-2018.3...
moving /nix/store/bhvmfhr4xy27r4bi9nhca2nwchq4shzn-batctl-2018.3/sbin/* to /nix/store/bhvmfhr4xy27r4bi9nhca2nwchq4shzn-batctl-2018.3/bin
/nix/store/bhvmfhr4xy27r4bi9nhca2nwchq4shzn-batctl-2018.3
```

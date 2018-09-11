From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Tue, 11 Sep 2018 21:34:21 +0000
Message-ID: <46362.c420433407@nixpkgs.nixlore.dev>
In-Reply-To: <46362@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#issuecomment-420433407
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46362&attempt_id=4a198c4b-fecb-4469-8e39-e9e3eee9852f)

Attempted: fd

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/0rinyr3nwsl0iy32v8nandj6w9gkbn6k-fd-7.1.0/man to /nix/store/0rinyr3nwsl0iy32v8nandj6w9gkbn6k-fd-7.1.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/0rinyr3nwsl0iy32v8nandj6w9gkbn6k-fd-7.1.0
shrinking /nix/store/0rinyr3nwsl0iy32v8nandj6w9gkbn6k-fd-7.1.0/bin/fd
gzipping man pages under /nix/store/0rinyr3nwsl0iy32v8nandj6w9gkbn6k-fd-7.1.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0rinyr3nwsl0iy32v8nandj6w9gkbn6k-fd-7.1.0/bin
patching script interpreter paths in /nix/store/0rinyr3nwsl0iy32v8nandj6w9gkbn6k-fd-7.1.0
checking for references to /build in /nix/store/0rinyr3nwsl0iy32v8nandj6w9gkbn6k-fd-7.1.0...
/nix/store/0rinyr3nwsl0iy32v8nandj6w9gkbn6k-fd-7.1.0
```

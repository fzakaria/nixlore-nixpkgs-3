From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compactor: 0.11.0 -> 0.11.1
Date: Mon, 24 Sep 2018 16:24:24 +0000
Message-ID: <47271.c424036647@nixpkgs.nixlore.dev>
In-Reply-To: <47271@nixpkgs.nixlore.dev>
References: <47271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47271#issuecomment-424036647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47271&attempt_id=88d7384d-58d3-4f12-9d3b-454e4f998bbf)

Attempted: compactor

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fyh8nff7kf981vfqfnry1ha30k3b3rc8-compactor-0.11.1
shrinking /nix/store/fyh8nff7kf981vfqfnry1ha30k3b3rc8-compactor-0.11.1/bin/inspector
shrinking /nix/store/fyh8nff7kf981vfqfnry1ha30k3b3rc8-compactor-0.11.1/bin/compactor
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fyh8nff7kf981vfqfnry1ha30k3b3rc8-compactor-0.11.1/bin
patching script interpreter paths in /nix/store/fyh8nff7kf981vfqfnry1ha30k3b3rc8-compactor-0.11.1
checking for references to /build in /nix/store/fyh8nff7kf981vfqfnry1ha30k3b3rc8-compactor-0.11.1...
/nix/store/fyh8nff7kf981vfqfnry1ha30k3b3rc8-compactor-0.11.1
```

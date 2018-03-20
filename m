From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: 0.9.5 -> 0.10.0
Date: Tue, 20 Mar 2018 15:02:57 +0000
Message-ID: <37455.c374630993@nixpkgs.nixlore.dev>
In-Reply-To: <37455@nixpkgs.nixlore.dev>
References: <37455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37455#issuecomment-374630993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37455&attempt_id=81c6231a-c458-410f-9b9d-75c1ead5e3ee)

Attempted: jsonnet

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8njsr52kapjjvir9srfyv9sr8mgb6bpp-jsonnet-0.10.0
shrinking /nix/store/8njsr52kapjjvir9srfyv9sr8mgb6bpp-jsonnet-0.10.0/bin/jsonnet
shrinking /nix/store/8njsr52kapjjvir9srfyv9sr8mgb6bpp-jsonnet-0.10.0/lib/libjsonnet.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8njsr52kapjjvir9srfyv9sr8mgb6bpp-jsonnet-0.10.0/lib  /nix/store/8njsr52kapjjvir9srfyv9sr8mgb6bpp-jsonnet-0.10.0/bin
patching script interpreter paths in /nix/store/8njsr52kapjjvir9srfyv9sr8mgb6bpp-jsonnet-0.10.0
checking for references to /tmp/nix-build-jsonnet-0.10.0.drv-0 in /nix/store/8njsr52kapjjvir9srfyv9sr8mgb6bpp-jsonnet-0.10.0...
/nix/store/8njsr52kapjjvir9srfyv9sr8mgb6bpp-jsonnet-0.10.0
```

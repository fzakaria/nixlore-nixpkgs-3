From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] monero-gui: 2018-03-31 -> 0.12.0.0
Date: Tue, 03 Apr 2018 21:02:44 +0000
Message-ID: <38408.c378398274@nixpkgs.nixlore.dev>
In-Reply-To: <38408@nixpkgs.nixlore.dev>
References: <38408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38408#issuecomment-378398274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38408&attempt_id=abe81efe-a0d3-4c59-8d41-5cd6a98c43b4)

Attempted: monero-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wba23w76rjs8ql1mmmv8d55cprmf6zip-monero-gui-0.12.0.0
shrinking /nix/store/wba23w76rjs8ql1mmmv8d55cprmf6zip-monero-gui-0.12.0.0/bin/monero-wallet-gui
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wba23w76rjs8ql1mmmv8d55cprmf6zip-monero-gui-0.12.0.0/bin
patching script interpreter paths in /nix/store/wba23w76rjs8ql1mmmv8d55cprmf6zip-monero-gui-0.12.0.0
checking for references to /build in /nix/store/wba23w76rjs8ql1mmmv8d55cprmf6zip-monero-gui-0.12.0.0...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/wba23w76rjs8ql1mmmv8d55cprmf6zip-monero-gui-0.12.0.0
```

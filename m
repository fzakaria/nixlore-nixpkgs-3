From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluez: use python3
Date: Sun, 05 Aug 2018 23:35:29 +0000
Message-ID: <44398.c410556567@nixpkgs.nixlore.dev>
In-Reply-To: <44398@nixpkgs.nixlore.dev>
References: <44398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44398#issuecomment-410556567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44398&attempt_id=e4aa174a-1d75-4699-a737-251b0dda649f)

Attempted: blueman, bluez

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/81yv134wfram6hy6li2sxkiymmgbld2p-obex-data-server-0.4.6
shrinking /nix/store/81yv134wfram6hy6li2sxkiymmgbld2p-obex-data-server-0.4.6/bin/obex-data-server
gzipping man pages under /nix/store/81yv134wfram6hy6li2sxkiymmgbld2p-obex-data-server-0.4.6/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/81yv134wfram6hy6li2sxkiymmgbld2p-obex-data-server-0.4.6/bin
patching script interpreter paths in /nix/store/81yv134wfram6hy6li2sxkiymmgbld2p-obex-data-server-0.4.6
checking for references to /build in /nix/store/81yv134wfram6hy6li2sxkiymmgbld2p-obex-data-server-0.4.6...
cannot build derivation '/nix/store/mh368r5cwxcxb1jklzmcwfqn9xlzv06g-blueman-2.0.5.drv': 2 dependencies couldn't be built
error: build of '/nix/store/mh368r5cwxcxb1jklzmcwfqn9xlzv06g-blueman-2.0.5.drv' failed
```

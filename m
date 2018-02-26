From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmtcp: 2.5.1 -> 2.5.2
Date: Mon, 26 Feb 2018 05:23:10 +0000
Message-ID: <35616.c368393351@nixpkgs.nixlore.dev>
In-Reply-To: <35616@nixpkgs.nixlore.dev>
References: <35616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35616#issuecomment-368393351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35616&attempt_id=77969f76-b66e-44db-82ab-c3b2f101792d)

Partial log (click to expand)
```
shrinking /nix/store/wqfp61p8az1iagpmqfm2zq0cbl7ifgqh-dmtcp-2.5.2/bin/dmtcp_ssh
shrinking /nix/store/wqfp61p8az1iagpmqfm2zq0cbl7ifgqh-dmtcp-2.5.2/bin/mtcp_restart
cannot find section .dynamic
gzipping man pages under /nix/store/wqfp61p8az1iagpmqfm2zq0cbl7ifgqh-dmtcp-2.5.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wqfp61p8az1iagpmqfm2zq0cbl7ifgqh-dmtcp-2.5.2/lib  /nix/store/wqfp61p8az1iagpmqfm2zq0cbl7ifgqh-dmtcp-2.5.2/bin
patching script interpreter paths in /nix/store/wqfp61p8az1iagpmqfm2zq0cbl7ifgqh-dmtcp-2.5.2
checking for references to /build in /nix/store/wqfp61p8az1iagpmqfm2zq0cbl7ifgqh-dmtcp-2.5.2...
cannot find section .dynamic
/nix/store/wqfp61p8az1iagpmqfm2zq0cbl7ifgqh-dmtcp-2.5.2
```

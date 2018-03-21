From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpc_2: 2.0.20171212 -> 2.0.20180222
Date: Wed, 21 Mar 2018 01:09:06 +0000
Message-ID: <37511.c374808491@nixpkgs.nixlore.dev>
In-Reply-To: <37511@nixpkgs.nixlore.dev>
References: <37511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37511#issuecomment-374808491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37511&attempt_id=f42ca47f-4092-48e3-b4f9-1f58908eb22e)

Attempted: miniupnpc_2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1alwddvdz1x0nj1kn65whnlqxvvl83ws-miniupnpc-2.0.20180222
shrinking /nix/store/1alwddvdz1x0nj1kn65whnlqxvvl83ws-miniupnpc-2.0.20180222/bin/upnpc
shrinking /nix/store/1alwddvdz1x0nj1kn65whnlqxvvl83ws-miniupnpc-2.0.20180222/lib/libminiupnpc.so.16
gzipping man pages under /nix/store/1alwddvdz1x0nj1kn65whnlqxvvl83ws-miniupnpc-2.0.20180222/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1alwddvdz1x0nj1kn65whnlqxvvl83ws-miniupnpc-2.0.20180222/lib  /nix/store/1alwddvdz1x0nj1kn65whnlqxvvl83ws-miniupnpc-2.0.20180222/bin
patching script interpreter paths in /nix/store/1alwddvdz1x0nj1kn65whnlqxvvl83ws-miniupnpc-2.0.20180222
/nix/store/1alwddvdz1x0nj1kn65whnlqxvvl83ws-miniupnpc-2.0.20180222/bin/external-ip: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/1alwddvdz1x0nj1kn65whnlqxvvl83ws-miniupnpc-2.0.20180222...
/nix/store/1alwddvdz1x0nj1kn65whnlqxvvl83ws-miniupnpc-2.0.20180222
```

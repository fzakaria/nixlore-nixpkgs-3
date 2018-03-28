From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppp: fix build with newer kernel headers
Date: Wed, 28 Mar 2018 14:53:38 +0000
Message-ID: <38002.c376916077@nixpkgs.nixlore.dev>
In-Reply-To: <38002@nixpkgs.nixlore.dev>
References: <38002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38002#issuecomment-376916077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38002&attempt_id=bb700f64-846b-48f6-b13d-7f2811144316)

Attempted: ppp

Partial log (click to expand)
```
gzipping man pages under /nix/store/krzz001p43vfysvz3imyhzm25pspfn4x-ppp-2.4.7/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/krzz001p43vfysvz3imyhzm25pspfn4x-ppp-2.4.7/lib  /nix/store/krzz001p43vfysvz3imyhzm25pspfn4x-ppp-2.4.7/bin  /nix/store/krzz001p43vfysvz3imyhzm25pspfn4x-ppp-2.4.7/sbin
patching script interpreter paths in /nix/store/krzz001p43vfysvz3imyhzm25pspfn4x-ppp-2.4.7
/nix/store/krzz001p43vfysvz3imyhzm25pspfn4x-ppp-2.4.7/bin/plog: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/krzz001p43vfysvz3imyhzm25pspfn4x-ppp-2.4.7/bin/poff: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/krzz001p43vfysvz3imyhzm25pspfn4x-ppp-2.4.7/bin/pon: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-ppp-2.4.7.drv-0 in /nix/store/krzz001p43vfysvz3imyhzm25pspfn4x-ppp-2.4.7...
moving /nix/store/krzz001p43vfysvz3imyhzm25pspfn4x-ppp-2.4.7/sbin/* to /nix/store/krzz001p43vfysvz3imyhzm25pspfn4x-ppp-2.4.7/bin
/nix/store/krzz001p43vfysvz3imyhzm25pspfn4x-ppp-2.4.7
```

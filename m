From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visualvm: 1.4 -> 1.4.1
Date: Mon, 30 Apr 2018 16:08:25 +0000
Message-ID: <39721.c385446460@nixpkgs.nixlore.dev>
In-Reply-To: <39721@nixpkgs.nixlore.dev>
References: <39721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39721#issuecomment-385446460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39721&attempt_id=215baaf7-3e56-4f0a-aee1-5fdabc993f1f)

Attempted: visualvm

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gfzabph5623zpy439zc6269h5jyadgng-visualvm-1.4.1/bin
patching script interpreter paths in /nix/store/gfzabph5623zpy439zc6269h5jyadgng-visualvm-1.4.1
/nix/store/gfzabph5623zpy439zc6269h5jyadgng-visualvm-1.4.1/bin/.visualvm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/gfzabph5623zpy439zc6269h5jyadgng-visualvm-1.4.1/platform/lib/nbexec: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/gfzabph5623zpy439zc6269h5jyadgng-visualvm-1.4.1
```

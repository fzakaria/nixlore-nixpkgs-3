From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znc: add option to enable unicode support
Date: Thu, 18 Oct 2018 19:58:31 +0000
Message-ID: <48678.c431141817@nixpkgs.nixlore.dev>
In-Reply-To: <48678@nixpkgs.nixlore.dev>
References: <48678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48678#issuecomment-431141817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48678&attempt_id=5fafeca0-c70a-4eab-9b65-f894c5a59660)

Attempted: znc

Partial log (click to expand)
```
shrinking /nix/store/ckjnxd5hx03id9j6f7hf2sdkmk690ysp-znc-1.7.1/lib/znc/cert.so
shrinking /nix/store/ckjnxd5hx03id9j6f7hf2sdkmk690ysp-znc-1.7.1/lib/znc/simple_away.so
shrinking /nix/store/ckjnxd5hx03id9j6f7hf2sdkmk690ysp-znc-1.7.1/lib/znc/route_replies.so
gzipping man pages under /nix/store/ckjnxd5hx03id9j6f7hf2sdkmk690ysp-znc-1.7.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ckjnxd5hx03id9j6f7hf2sdkmk690ysp-znc-1.7.1/lib  /nix/store/ckjnxd5hx03id9j6f7hf2sdkmk690ysp-znc-1.7.1/bin
patching script interpreter paths in /nix/store/ckjnxd5hx03id9j6f7hf2sdkmk690ysp-znc-1.7.1
/nix/store/ckjnxd5hx03id9j6f7hf2sdkmk690ysp-znc-1.7.1/bin/znc-buildmod: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ckjnxd5hx03id9j6f7hf2sdkmk690ysp-znc-1.7.1...
/nix/store/ckjnxd5hx03id9j6f7hf2sdkmk690ysp-znc-1.7.1
```

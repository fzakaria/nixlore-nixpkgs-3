From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdd: 1.1 -> 1.2
Date: Wed, 23 May 2018 04:26:17 +0000
Message-ID: <40962.c391216311@nixpkgs.nixlore.dev>
In-Reply-To: <40962@nixpkgs.nixlore.dev>
References: <40962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40962#issuecomment-391216311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40962&attempt_id=77b55890-7c0a-4738-bd00-6fdbf1cf0f4f)

Attempted: pdd

Partial log (click to expand)
```
install -m644 README.md /nix/store/m06qampg0plxjcmqnahzzsb37sxchwyp-pdd-1.2/share/doc/pdd
rm -f pdd.1.gz
post-installation fixup
gzipping man pages under /nix/store/m06qampg0plxjcmqnahzzsb37sxchwyp-pdd-1.2/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/m06qampg0plxjcmqnahzzsb37sxchwyp-pdd-1.2/bin
patching script interpreter paths in /nix/store/m06qampg0plxjcmqnahzzsb37sxchwyp-pdd-1.2
/nix/store/m06qampg0plxjcmqnahzzsb37sxchwyp-pdd-1.2/bin/pdd: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sm6n6vgc3gy064nnvc49b5g8a6n2cn8h-python3-3.6.5/bin/python3"
wrapping `/nix/store/m06qampg0plxjcmqnahzzsb37sxchwyp-pdd-1.2/bin/pdd'...
/nix/store/m06qampg0plxjcmqnahzzsb37sxchwyp-pdd-1.2
```

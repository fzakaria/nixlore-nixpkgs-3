From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sec: 2.7.7 -> 2.7.12
Date: Wed, 28 Feb 2018 04:08:06 +0000
Message-ID: <36016.c369115197@nixpkgs.nixlore.dev>
In-Reply-To: <36016@nixpkgs.nixlore.dev>
References: <36016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36016#issuecomment-369115197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36016&attempt_id=927bc249-8645-4530-9a37-e125c7cb961c)

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/509qkdsl4lkvk3c30y0j5vanz6zazjdd-sec-2.7.12/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/509qkdsl4lkvk3c30y0j5vanz6zazjdd-sec-2.7.12/bin
patching script interpreter paths in /nix/store/509qkdsl4lkvk3c30y0j5vanz6zazjdd-sec-2.7.12
/nix/store/509qkdsl4lkvk3c30y0j5vanz6zazjdd-sec-2.7.12/bin/sec: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/zdy8xlih8znc7kkgdwhsih504hy8c8w0-perl-5.24.3/bin/perl -w"
/nix/store/509qkdsl4lkvk3c30y0j5vanz6zazjdd-sec-2.7.12
```

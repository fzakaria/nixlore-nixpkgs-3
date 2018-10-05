From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: 9.24 -> 9.25
Date: Fri, 05 Oct 2018 21:29:44 +0000
Message-ID: <47934.c427504141@nixpkgs.nixlore.dev>
In-Reply-To: <47934@nixpkgs.nixlore.dev>
References: <47934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47934#issuecomment-427504141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47934&attempt_id=d8a28614-e5c2-4646-b098-80f2062ec03d)

Attempted: ghostscript

Partial log (click to expand)
```
/nix/store/zafaswqi6l7x8bpv4cpxi2xchxc152yf-ghostscript-9.25/bin/ps2pdfwr: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/zafaswqi6l7x8bpv4cpxi2xchxc152yf-ghostscript-9.25/bin/ps2ps: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/zafaswqi6l7x8bpv4cpxi2xchxc152yf-ghostscript-9.25/bin/ps2ps2: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/zafaswqi6l7x8bpv4cpxi2xchxc152yf-ghostscript-9.25/bin/unix-lpr.sh: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
gzipping man pages under /nix/store/xrjhcpmj5mxf1z4g5c387mrf9pgxmhwg-ghostscript-9.25-man/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/xrjhcpmj5mxf1z4g5c387mrf9pgxmhwg-ghostscript-9.25-man
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/4sv8y87vxmd65s6n88kkzg9x4f0zpafl-ghostscript-9.25-doc
/nix/store/zafaswqi6l7x8bpv4cpxi2xchxc152yf-ghostscript-9.25
```

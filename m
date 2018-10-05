From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: update hash
Date: Fri, 05 Oct 2018 23:49:25 +0000
Message-ID: <47946.c427527388@nixpkgs.nixlore.dev>
In-Reply-To: <47946@nixpkgs.nixlore.dev>
References: <47946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47946#issuecomment-427527388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47946&attempt_id=f9d30a8d-c547-4dbd-a54b-835c4b3aafd9)

Attempted: ghostscript

Partial log (click to expand)
```
/nix/store/vv68ia0dscwvqhgxfv7dfgslykgmj0rr-ghostscript-9.25/bin/ps2pdfwr: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/vv68ia0dscwvqhgxfv7dfgslykgmj0rr-ghostscript-9.25/bin/ps2ps: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/vv68ia0dscwvqhgxfv7dfgslykgmj0rr-ghostscript-9.25/bin/ps2ps2: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/vv68ia0dscwvqhgxfv7dfgslykgmj0rr-ghostscript-9.25/bin/unix-lpr.sh: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
gzipping man pages under /nix/store/hmcc7f5xcds7bfc95zzwhykmw9cwf620-ghostscript-9.25-man/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/hmcc7f5xcds7bfc95zzwhykmw9cwf620-ghostscript-9.25-man
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/yz219327kzj3546jym2f5v219r9cjy7b-ghostscript-9.25-doc
/nix/store/vv68ia0dscwvqhgxfv7dfgslykgmj0rr-ghostscript-9.25
```

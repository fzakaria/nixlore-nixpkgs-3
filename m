From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: 1.4.49 -> 1.4.50
Date: Fri, 17 Aug 2018 04:30:54 +0000
Message-ID: <45181.c413754496@nixpkgs.nixlore.dev>
In-Reply-To: <45181@nixpkgs.nixlore.dev>
References: <45181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45181#issuecomment-413754496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45181&attempt_id=b47c6f32-875e-4d86-a15f-cbadea64d3f1)

Attempted: lighttpd

Partial log (click to expand)
```
shrinking /nix/store/1mj9dfrrjagh5kaqzxafjsx0cy5ljlag-lighttpd-1.4.50/lib/mod_indexfile.so
shrinking /nix/store/1mj9dfrrjagh5kaqzxafjsx0cy5ljlag-lighttpd-1.4.50/lib/mod_auth.so
shrinking /nix/store/1mj9dfrrjagh5kaqzxafjsx0cy5ljlag-lighttpd-1.4.50/lib/mod_rewrite.so
shrinking /nix/store/1mj9dfrrjagh5kaqzxafjsx0cy5ljlag-lighttpd-1.4.50/lib/mod_proxy.so
gzipping man pages under /nix/store/1mj9dfrrjagh5kaqzxafjsx0cy5ljlag-lighttpd-1.4.50/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1mj9dfrrjagh5kaqzxafjsx0cy5ljlag-lighttpd-1.4.50/lib  /nix/store/1mj9dfrrjagh5kaqzxafjsx0cy5ljlag-lighttpd-1.4.50/sbin
patching script interpreter paths in /nix/store/1mj9dfrrjagh5kaqzxafjsx0cy5ljlag-lighttpd-1.4.50
checking for references to /build in /nix/store/1mj9dfrrjagh5kaqzxafjsx0cy5ljlag-lighttpd-1.4.50...
moving /nix/store/1mj9dfrrjagh5kaqzxafjsx0cy5ljlag-lighttpd-1.4.50/sbin/* to /nix/store/1mj9dfrrjagh5kaqzxafjsx0cy5ljlag-lighttpd-1.4.50/bin
```

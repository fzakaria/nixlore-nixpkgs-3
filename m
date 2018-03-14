From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Wed, 14 Mar 2018 12:33:03 +0000
Message-ID: <30429.c373004708@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-373004708
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30429&attempt_id=9f40d187-dfcc-4b69-8378-ddd7f1e06552)

Attempted: alot, gpgme

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/lm2n7jppx7b7fn436b8548x366ixka8f-python2.7-alot-0.7
checking for references to /build in /nix/store/lm2n7jppx7b7fn436b8548x366ixka8f-python2.7-alot-0.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/kpfaxc5xyc9qb0bnp86q86xbmb34l1rs-python2.7-alot-0.7-man
gzipping man pages under /nix/store/kpfaxc5xyc9qb0bnp86q86xbmb34l1rs-python2.7-alot-0.7-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/kpfaxc5xyc9qb0bnp86q86xbmb34l1rs-python2.7-alot-0.7-man
checking for references to /build in /nix/store/kpfaxc5xyc9qb0bnp86q86xbmb34l1rs-python2.7-alot-0.7-man...
wrapping `/nix/store/lm2n7jppx7b7fn436b8548x366ixka8f-python2.7-alot-0.7/bin/.alot-wrapped'...
/nix/store/lm2n7jppx7b7fn436b8548x366ixka8f-python2.7-alot-0.7
/nix/store/a7idzs9ryxhkrbwl1lnwvhj2xin8nziw-gpgme-1.10.0
```

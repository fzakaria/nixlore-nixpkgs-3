From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt/neomutt: work around S/MIME issues with `application/pgp-encrypted`
Date: Mon, 26 Nov 2018 09:21:52 +0000
Message-ID: <50927.c441570616@nixpkgs.nixlore.dev>
In-Reply-To: <50927@nixpkgs.nixlore.dev>
References: <50927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50927#issuecomment-441570616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50927&attempt_id=5c083129-0633-4371-9e4b-5523947fa1ac)

Attempted: mutt

Partial log (click to expand)
```
shrinking /nix/store/lj4xy9992gvpzs6f4wwa8c20q22ds7zx-mutt-1.10.1/bin/mutt
gzipping man pages under /nix/store/lj4xy9992gvpzs6f4wwa8c20q22ds7zx-mutt-1.10.1/share/man/
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lj4xy9992gvpzs6f4wwa8c20q22ds7zx-mutt-1.10.1/bin
patching script interpreter paths in /nix/store/lj4xy9992gvpzs6f4wwa8c20q22ds7zx-mutt-1.10.1
/nix/store/lj4xy9992gvpzs6f4wwa8c20q22ds7zx-mutt-1.10.1/bin/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/nv50smxc219sc49cwgvp0fi9w172y1b4-perl-5.28.0/bin/perl -w"
/nix/store/lj4xy9992gvpzs6f4wwa8c20q22ds7zx-mutt-1.10.1/bin/flea: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
/nix/store/lj4xy9992gvpzs6f4wwa8c20q22ds7zx-mutt-1.10.1/bin/muttbug: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/lj4xy9992gvpzs6f4wwa8c20q22ds7zx-mutt-1.10.1...
/nix/store/lj4xy9992gvpzs6f4wwa8c20q22ds7zx-mutt-1.10.1
```

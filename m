From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-contacts: fix compile failure due to clutter-gtk change
Date: Wed, 10 Oct 2018 03:02:09 +0000
Message-ID: <48135.c428421953@nixpkgs.nixlore.dev>
In-Reply-To: <48135@nixpkgs.nixlore.dev>
References: <48135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48135#issuecomment-428421953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48135&attempt_id=967e11d3-afb9-4617-9663-563bc9e83a04)

Attempted: gnome3.gnome-contacts

Partial log (click to expand)
```
Wrapping program /nix/store/yl6ajkzfdkw6g4a2bkbpysagczbpd21i-gnome-contacts-3.28.2/libexec/gnome-contacts-search-provider
shrinking RPATHs of ELF executables and libraries in /nix/store/yl6ajkzfdkw6g4a2bkbpysagczbpd21i-gnome-contacts-3.28.2
shrinking /nix/store/yl6ajkzfdkw6g4a2bkbpysagczbpd21i-gnome-contacts-3.28.2/libexec/.gnome-contacts-search-provider-wrapped
shrinking /nix/store/yl6ajkzfdkw6g4a2bkbpysagczbpd21i-gnome-contacts-3.28.2/bin/.gnome-contacts-wrapped
gzipping man pages under /nix/store/yl6ajkzfdkw6g4a2bkbpysagczbpd21i-gnome-contacts-3.28.2/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yl6ajkzfdkw6g4a2bkbpysagczbpd21i-gnome-contacts-3.28.2/libexec  /nix/store/yl6ajkzfdkw6g4a2bkbpysagczbpd21i-gnome-contacts-3.28.2/bin
patching script interpreter paths in /nix/store/yl6ajkzfdkw6g4a2bkbpysagczbpd21i-gnome-contacts-3.28.2
checking for references to /build in /nix/store/yl6ajkzfdkw6g4a2bkbpysagczbpd21i-gnome-contacts-3.28.2...
/nix/store/yl6ajkzfdkw6g4a2bkbpysagczbpd21i-gnome-contacts-3.28.2
```

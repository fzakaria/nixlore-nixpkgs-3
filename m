From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune-unstable: 2018-03-22 -> 2018-05-21, debug mode disabled
Date: Tue, 22 May 2018 00:20:16 +0000
Message-ID: <40889.c390824161@nixpkgs.nixlore.dev>
In-Reply-To: <40889@nixpkgs.nixlore.dev>
References: <40889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40889#issuecomment-390824161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40889&attempt_id=6fd624a1-6f34-493d-b92f-c89cd2cc860e)

Attempted: kakoune

Partial log (click to expand)
```
install -m 0644 ../doc/kak.1.gz /nix/store/iwnl3vzmqaag13qhg7dhr5c9q4348lxb-kakoune-unstable-2018-05-21/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iwnl3vzmqaag13qhg7dhr5c9q4348lxb-kakoune-unstable-2018-05-21
shrinking /nix/store/iwnl3vzmqaag13qhg7dhr5c9q4348lxb-kakoune-unstable-2018-05-21/bin/kak
gzipping man pages under /nix/store/iwnl3vzmqaag13qhg7dhr5c9q4348lxb-kakoune-unstable-2018-05-21/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iwnl3vzmqaag13qhg7dhr5c9q4348lxb-kakoune-unstable-2018-05-21/bin
patching script interpreter paths in /nix/store/iwnl3vzmqaag13qhg7dhr5c9q4348lxb-kakoune-unstable-2018-05-21
checking for references to /build in /nix/store/iwnl3vzmqaag13qhg7dhr5c9q4348lxb-kakoune-unstable-2018-05-21...
/nix/store/iwnl3vzmqaag13qhg7dhr5c9q4348lxb-kakoune-unstable-2018-05-21
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 22.0.0 -> 23.0.0
Date: Sat, 12 May 2018 12:53:07 +0000
Message-ID: <40081.c388553283@nixpkgs.nixlore.dev>
In-Reply-To: <40081@nixpkgs.nixlore.dev>
References: <40081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40081#issuecomment-388553283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40081&attempt_id=49337d42-3aa0-4cfc-aea2-2930e1345f9a)

Attempted: mkvtoolnix-cli

Partial log (click to expand)
```
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c src/mkvmerge /nix/store/j2pb6biy5p11d6v03my9cmx414qgza41-mkvtoolnix-23.0.0/bin/mkvmerge
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c src/mkvinfo /nix/store/j2pb6biy5p11d6v03my9cmx414qgza41-mkvtoolnix-23.0.0/bin/mkvinfo
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c src/mkvextract /nix/store/j2pb6biy5p11d6v03my9cmx414qgza41-mkvtoolnix-23.0.0/bin/mkvextract
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c src/mkvpropedit /nix/store/j2pb6biy5p11d6v03my9cmx414qgza41-mkvtoolnix-23.0.0/bin/mkvpropedit
post-installation fixup
gzipping man pages under /nix/store/j2pb6biy5p11d6v03my9cmx414qgza41-mkvtoolnix-23.0.0/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j2pb6biy5p11d6v03my9cmx414qgza41-mkvtoolnix-23.0.0/bin
patching script interpreter paths in /nix/store/j2pb6biy5p11d6v03my9cmx414qgza41-mkvtoolnix-23.0.0
/nix/store/j2pb6biy5p11d6v03my9cmx414qgza41-mkvtoolnix-23.0.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: 2017-04-12 -> 2018-02-15
Date: Sat, 17 Feb 2018 21:38:50 +0000
Message-ID: <35085.c366473389@nixpkgs.nixlore.dev>
In-Reply-To: <35085@nixpkgs.nixlore.dev>
References: <35085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35085#issuecomment-366473389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35085&attempt_id=4e0b6898-3e8a-465a-b416-3b5388fad459)

Partial log (click to expand)
```
install -m 0644 ../doc/kak.1.gz /nix/store/kyrbdzwx6cbf0azlg7cx30i3bslawsx4-kakoune-unstable-2018-02-15/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kyrbdzwx6cbf0azlg7cx30i3bslawsx4-kakoune-unstable-2018-02-15
shrinking /nix/store/kyrbdzwx6cbf0azlg7cx30i3bslawsx4-kakoune-unstable-2018-02-15/bin/kak
gzipping man pages under /nix/store/kyrbdzwx6cbf0azlg7cx30i3bslawsx4-kakoune-unstable-2018-02-15/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kyrbdzwx6cbf0azlg7cx30i3bslawsx4-kakoune-unstable-2018-02-15/bin 
patching script interpreter paths in /nix/store/kyrbdzwx6cbf0azlg7cx30i3bslawsx4-kakoune-unstable-2018-02-15
checking for references to /tmp/nix-build-kakoune-unstable-2018-02-15.drv-0 in /nix/store/kyrbdzwx6cbf0azlg7cx30i3bslawsx4-kakoune-unstable-2018-02-15...
/nix/store/kyrbdzwx6cbf0azlg7cx30i3bslawsx4-kakoune-unstable-2018-02-15
```

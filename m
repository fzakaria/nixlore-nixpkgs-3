From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniguruma: remove darwin install_name patch
Date: Mon, 23 Apr 2018 22:47:00 +0000
Message-ID: <39393.c383746714@nixpkgs.nixlore.dev>
In-Reply-To: <39393@nixpkgs.nixlore.dev>
References: <39393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39393#issuecomment-383746714
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39393&attempt_id=60c739a5-7da1-4023-b519-4dff97f683a2)

Attempted: oniguruma

Partial log (click to expand)
```
-- Installing: /nix/store/3z7nw2sv1bsd7x5zhbcaklf2sq04c9sx-onig-6.8.2/share/AUTHORS
-- Installing: /nix/store/3z7nw2sv1bsd7x5zhbcaklf2sq04c9sx-onig-6.8.2/share/COPYING
-- Installing: /nix/store/3z7nw2sv1bsd7x5zhbcaklf2sq04c9sx-onig-6.8.2/share/HISTORY
-- Installing: /nix/store/3z7nw2sv1bsd7x5zhbcaklf2sq04c9sx-onig-6.8.2/share/README.md
-- Installing: /nix/store/3z7nw2sv1bsd7x5zhbcaklf2sq04c9sx-onig-6.8.2/lib/pkgconfig/oniguruma.pc
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3z7nw2sv1bsd7x5zhbcaklf2sq04c9sx-onig-6.8.2/lib
patching script interpreter paths in /nix/store/3z7nw2sv1bsd7x5zhbcaklf2sq04c9sx-onig-6.8.2
/nix/store/3z7nw2sv1bsd7x5zhbcaklf2sq04c9sx-onig-6.8.2
```

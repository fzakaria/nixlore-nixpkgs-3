From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniguruma: remove darwin install_name patch
Date: Mon, 23 Apr 2018 22:46:58 +0000
Message-ID: <39393.c383746708@nixpkgs.nixlore.dev>
In-Reply-To: <39393@nixpkgs.nixlore.dev>
References: <39393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39393#issuecomment-383746708
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39393&attempt_id=39974384-ba26-4c31-acb6-fcad34b2152b)

Attempted: oniguruma

Partial log (click to expand)
```
-- Installing: /nix/store/9j6cm87m5qsdjkwikabjc4rrg1mh7dq8-onig-6.8.2/share/README.md
-- Installing: /nix/store/9j6cm87m5qsdjkwikabjc4rrg1mh7dq8-onig-6.8.2/lib/pkgconfig/oniguruma.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9j6cm87m5qsdjkwikabjc4rrg1mh7dq8-onig-6.8.2
shrinking /nix/store/9j6cm87m5qsdjkwikabjc4rrg1mh7dq8-onig-6.8.2/lib/libonig.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9j6cm87m5qsdjkwikabjc4rrg1mh7dq8-onig-6.8.2/lib
patching script interpreter paths in /nix/store/9j6cm87m5qsdjkwikabjc4rrg1mh7dq8-onig-6.8.2
checking for references to /build in /nix/store/9j6cm87m5qsdjkwikabjc4rrg1mh7dq8-onig-6.8.2...
/nix/store/9j6cm87m5qsdjkwikabjc4rrg1mh7dq8-onig-6.8.2
```

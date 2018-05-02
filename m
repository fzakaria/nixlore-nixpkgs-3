From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: 4.15 -> 4.16
Date: Wed, 02 May 2018 21:37:22 +0000
Message-ID: <39887.c386129389@nixpkgs.nixlore.dev>
In-Reply-To: <39887@nixpkgs.nixlore.dev>
References: <39887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39887#issuecomment-386129389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39887&attempt_id=8b552cef-1ba4-4135-8774-4a6df34db351)

Attempted: man-pages

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash MANDIR=\$\(out\)/share/man
for i in man?; do \
        install -d -m 755 /nix/store/f0ipggb6p821dvjayzih63a5hjijw3yf-man-pages-4.16/share/man/"$i" || exit $?; \
        install -m 644 "$i"/* /nix/store/f0ipggb6p821dvjayzih63a5hjijw3yf-man-pages-4.16/share/man/"$i" || exit $?; \
done
post-installation fixup
gzipping man pages under /nix/store/f0ipggb6p821dvjayzih63a5hjijw3yf-man-pages-4.16/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/f0ipggb6p821dvjayzih63a5hjijw3yf-man-pages-4.16
/nix/store/f0ipggb6p821dvjayzih63a5hjijw3yf-man-pages-4.16
```

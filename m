From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: 4.14 -> 4.15
Date: Tue, 27 Feb 2018 16:36:42 +0000
Message-ID: <35877.c368940850@nixpkgs.nixlore.dev>
In-Reply-To: <35877@nixpkgs.nixlore.dev>
References: <35877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35877#issuecomment-368940850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35877&attempt_id=fb4cb2b7-e752-4324-b5c4-2b811320895b)

Partial log (click to expand)
```
        install -d -m 755 /nix/store/1nl64q4xgdzmc35d290g1sa1v091r0f5-man-pages-4.15/share/man/"$i" || exit $?; \
        install -m 644 "$i"/* /nix/store/1nl64q4xgdzmc35d290g1sa1v091r0f5-man-pages-4.15/share/man/"$i" || exit $?; \
done
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1nl64q4xgdzmc35d290g1sa1v091r0f5-man-pages-4.15
gzipping man pages under /nix/store/1nl64q4xgdzmc35d290g1sa1v091r0f5-man-pages-4.15/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/1nl64q4xgdzmc35d290g1sa1v091r0f5-man-pages-4.15
checking for references to /build in /nix/store/1nl64q4xgdzmc35d290g1sa1v091r0f5-man-pages-4.15...
/nix/store/1nl64q4xgdzmc35d290g1sa1v091r0f5-man-pages-4.15
```

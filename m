From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: 4.15 -> 4.16
Date: Wed, 02 May 2018 21:36:10 +0000
Message-ID: <39887.c386129106@nixpkgs.nixlore.dev>
In-Reply-To: <39887@nixpkgs.nixlore.dev>
References: <39887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39887#issuecomment-386129106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39887&attempt_id=f124be62-f03b-4b29-8c2e-b9f7dc8b44eb)

Attempted: man-pages

Partial log (click to expand)
```
        install -d -m 755 /nix/store/gqmgazrngzkjmwknvl468jik05cfddca-man-pages-4.16/share/man/"$i" || exit $?; \
        install -m 644 "$i"/* /nix/store/gqmgazrngzkjmwknvl468jik05cfddca-man-pages-4.16/share/man/"$i" || exit $?; \
done
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gqmgazrngzkjmwknvl468jik05cfddca-man-pages-4.16
gzipping man pages under /nix/store/gqmgazrngzkjmwknvl468jik05cfddca-man-pages-4.16/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gqmgazrngzkjmwknvl468jik05cfddca-man-pages-4.16
checking for references to /build in /nix/store/gqmgazrngzkjmwknvl468jik05cfddca-man-pages-4.16...
/nix/store/gqmgazrngzkjmwknvl468jik05cfddca-man-pages-4.16
```

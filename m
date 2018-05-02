From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: 4.15 -> 4.16
Date: Wed, 02 May 2018 21:35:25 +0000
Message-ID: <39887.c386128915@nixpkgs.nixlore.dev>
In-Reply-To: <39887@nixpkgs.nixlore.dev>
References: <39887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39887#issuecomment-386128915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39887&attempt_id=eeb9dd3f-125c-4f1b-85b2-a59c0c81b020)

Attempted: man-pages

Partial log (click to expand)
```
	install -d -m 755 /nix/store/w4srpacqzg5sg2q97yc6k19fc2g8bvb4-man-pages-4.16/share/man/"$i" || exit $?; \
	install -m 644 "$i"/* /nix/store/w4srpacqzg5sg2q97yc6k19fc2g8bvb4-man-pages-4.16/share/man/"$i" || exit $?; \
done
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w4srpacqzg5sg2q97yc6k19fc2g8bvb4-man-pages-4.16
gzipping man pages under /nix/store/w4srpacqzg5sg2q97yc6k19fc2g8bvb4-man-pages-4.16/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/w4srpacqzg5sg2q97yc6k19fc2g8bvb4-man-pages-4.16
checking for references to /build in /nix/store/w4srpacqzg5sg2q97yc6k19fc2g8bvb4-man-pages-4.16...
/nix/store/w4srpacqzg5sg2q97yc6k19fc2g8bvb4-man-pages-4.16
```

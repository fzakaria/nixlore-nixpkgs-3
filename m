From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libidn: 1.33 -> 1.34
Date: Sun, 01 Apr 2018 09:13:40 +0000
Message-ID: <38290.c377773709@nixpkgs.nixlore.dev>
In-Reply-To: <38290@nixpkgs.nixlore.dev>
References: <38290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38290#issuecomment-377773709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38290&attempt_id=e61cb2cc-0a6d-42f9-86b0-61c6f338ba6c)

Attempted: libidn

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/q0rllgf5n9p27cvzbb5za4zfz9ihpn4n-libidn-1.34-info
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/q0rllgf5n9p27cvzbb5za4zfz9ihpn4n-libidn-1.34-info
checking for references to /build in /nix/store/q0rllgf5n9p27cvzbb5za4zfz9ihpn4n-libidn-1.34-info...
shrinking RPATHs of ELF executables and libraries in /nix/store/gc7wqi5i8447k0zy8j1sxdc5gwjkgq0d-libidn-1.34-devdoc
gzipping man pages under /nix/store/gc7wqi5i8447k0zy8j1sxdc5gwjkgq0d-libidn-1.34-devdoc/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/gc7wqi5i8447k0zy8j1sxdc5gwjkgq0d-libidn-1.34-devdoc
checking for references to /build in /nix/store/gc7wqi5i8447k0zy8j1sxdc5gwjkgq0d-libidn-1.34-devdoc...
/nix/store/5dcln8swawk889pxril9ymrigp10inkw-libidn-1.34-bin
```

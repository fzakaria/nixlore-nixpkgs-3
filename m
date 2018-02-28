From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_wrapper: 1.0.3 -> 1.1.3
Date: Wed, 28 Feb 2018 07:54:26 +0000
Message-ID: <35927.c369151312@nixpkgs.nixlore.dev>
In-Reply-To: <35927@nixpkgs.nixlore.dev>
References: <35927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35927#issuecomment-369151312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35927&attempt_id=7317c11f-970e-43e9-b373-37638a9d5503)

Partial log (click to expand)
```
-- Installing: /nix/store/qj1zaafy468syddv173ggnhfjfhss4mj-nss_wrapper-1.1.3/share/man/man1/nss_wrapper.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qj1zaafy468syddv173ggnhfjfhss4mj-nss_wrapper-1.1.3
shrinking /nix/store/qj1zaafy468syddv173ggnhfjfhss4mj-nss_wrapper-1.1.3/lib/libnss_wrapper.so.0.2.3
gzipping man pages under /nix/store/qj1zaafy468syddv173ggnhfjfhss4mj-nss_wrapper-1.1.3/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qj1zaafy468syddv173ggnhfjfhss4mj-nss_wrapper-1.1.3/lib  /nix/store/qj1zaafy468syddv173ggnhfjfhss4mj-nss_wrapper-1.1.3/bin
patching script interpreter paths in /nix/store/qj1zaafy468syddv173ggnhfjfhss4mj-nss_wrapper-1.1.3
checking for references to /build in /nix/store/qj1zaafy468syddv173ggnhfjfhss4mj-nss_wrapper-1.1.3...
/nix/store/qj1zaafy468syddv173ggnhfjfhss4mj-nss_wrapper-1.1.3
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: disallow cc in perl
Date: Sun, 23 Sep 2018 07:27:56 +0000
Message-ID: <47207.c423797477@nixpkgs.nixlore.dev>
In-Reply-To: <47207@nixpkgs.nixlore.dev>
References: <47207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47207#issuecomment-423797477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47207&attempt_id=af621eb6-369e-4912-ac04-5bc56ea2a43e)

Attempted: perl

Partial log (click to expand)
```
gzipping man pages under /nix/store/z09ip74kg61j6nin6200ivj5wgvyl5y6-perl-5.28.0-man/share/man/
strip is /nix/store/338kyqvbhhyr0qayq3mv01k0axc1sld4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/z09ip74kg61j6nin6200ivj5wgvyl5y6-perl-5.28.0-man
checking for references to /build in /nix/store/z09ip74kg61j6nin6200ivj5wgvyl5y6-perl-5.28.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/sz0ckqzvqj99yyxg55gkg1sbqh4k75n0-perl-5.28.0-devdoc
gzipping man pages under /nix/store/sz0ckqzvqj99yyxg55gkg1sbqh4k75n0-perl-5.28.0-devdoc/share/man/
strip is /nix/store/338kyqvbhhyr0qayq3mv01k0axc1sld4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/sz0ckqzvqj99yyxg55gkg1sbqh4k75n0-perl-5.28.0-devdoc
checking for references to /build in /nix/store/sz0ckqzvqj99yyxg55gkg1sbqh4k75n0-perl-5.28.0-devdoc...
/nix/store/wpnrw8lk9r0s1d02yhqjc812iyi0iy6b-perl-5.28.0
```

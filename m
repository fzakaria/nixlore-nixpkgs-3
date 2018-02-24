From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.TextBibTeX: fix dylib path for Darwin
Date: Sat, 24 Feb 2018 19:50:18 +0000
Message-ID: <35438.c368254727@nixpkgs.nixlore.dev>
In-Reply-To: <35438@nixpkgs.nixlore.dev>
References: <35438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35438#issuecomment-368254727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35438&attempt_id=adca3c27-7be7-42e3-925c-7fe8a58f92c6)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/faaadks90ysgsrap8ys33np568ly1fq5-perl-Text-BibTeX-0.81/lib  /nix/store/faaadks90ysgsrap8ys33np568ly1fq5-perl-Text-BibTeX-0.81/lib64  /nix/store/faaadks90ysgsrap8ys33np568ly1fq5-perl-Text-BibTeX-0.81/bin
patching script interpreter paths in /nix/store/faaadks90ysgsrap8ys33np568ly1fq5-perl-Text-BibTeX-0.81
checking for references to /build in /nix/store/faaadks90ysgsrap8ys33np568ly1fq5-perl-Text-BibTeX-0.81...
moving /nix/store/faaadks90ysgsrap8ys33np568ly1fq5-perl-Text-BibTeX-0.81/lib64/* to /nix/store/faaadks90ysgsrap8ys33np568ly1fq5-perl-Text-BibTeX-0.81/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/30zyc7z011y3cgwqrydpfpqrqzvz6vmg-perl-Text-BibTeX-0.81-devdoc
gzipping man pages under /nix/store/30zyc7z011y3cgwqrydpfpqrqzvz6vmg-perl-Text-BibTeX-0.81-devdoc/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/30zyc7z011y3cgwqrydpfpqrqzvz6vmg-perl-Text-BibTeX-0.81-devdoc
checking for references to /build in /nix/store/30zyc7z011y3cgwqrydpfpqrqzvz6vmg-perl-Text-BibTeX-0.81-devdoc...
/nix/store/faaadks90ysgsrap8ys33np568ly1fq5-perl-Text-BibTeX-0.81
```

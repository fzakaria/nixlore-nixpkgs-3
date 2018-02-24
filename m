From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.TextBibTeX: fix dylib path for Darwin
Date: Sat, 24 Feb 2018 19:49:46 +0000
Message-ID: <35438.c368254689@nixpkgs.nixlore.dev>
In-Reply-To: <35438@nixpkgs.nixlore.dev>
References: <35438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35438#issuecomment-368254689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35438&attempt_id=81215d19-695e-4b54-afd5-4663875511a8)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/fa4f8q3yvir35lymcqn6kah4dqcy8vn7-perl-Text-BibTeX-0.81/lib  /nix/store/fa4f8q3yvir35lymcqn6kah4dqcy8vn7-perl-Text-BibTeX-0.81/lib64  /nix/store/fa4f8q3yvir35lymcqn6kah4dqcy8vn7-perl-Text-BibTeX-0.81/bin 
patching script interpreter paths in /nix/store/fa4f8q3yvir35lymcqn6kah4dqcy8vn7-perl-Text-BibTeX-0.81
checking for references to /tmp/nix-build-perl-Text-BibTeX-0.81.drv-0 in /nix/store/fa4f8q3yvir35lymcqn6kah4dqcy8vn7-perl-Text-BibTeX-0.81...
moving /nix/store/fa4f8q3yvir35lymcqn6kah4dqcy8vn7-perl-Text-BibTeX-0.81/lib64/* to /nix/store/fa4f8q3yvir35lymcqn6kah4dqcy8vn7-perl-Text-BibTeX-0.81/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/man0pdbf23ipw3gqa5bgnppfl5mhpzs1-perl-Text-BibTeX-0.81-devdoc
gzipping man pages under /nix/store/man0pdbf23ipw3gqa5bgnppfl5mhpzs1-perl-Text-BibTeX-0.81-devdoc/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/man0pdbf23ipw3gqa5bgnppfl5mhpzs1-perl-Text-BibTeX-0.81-devdoc
checking for references to /tmp/nix-build-perl-Text-BibTeX-0.81.drv-0 in /nix/store/man0pdbf23ipw3gqa5bgnppfl5mhpzs1-perl-Text-BibTeX-0.81-devdoc...
/nix/store/fa4f8q3yvir35lymcqn6kah4dqcy8vn7-perl-Text-BibTeX-0.81
```

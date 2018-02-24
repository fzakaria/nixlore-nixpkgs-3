From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.TextBibTeX: fix dylib path for Darwin
Date: Sat, 24 Feb 2018 19:50:36 +0000
Message-ID: <35438.c368254753@nixpkgs.nixlore.dev>
In-Reply-To: <35438@nixpkgs.nixlore.dev>
References: <35438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35438#issuecomment-368254753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35438&attempt_id=c3bf2fec-df99-475f-acbd-60a318defa3f)

Partial log (click to expand)
```
Moving /nix/store/67ik3454xnvlgmx7fqn4kdzjyphbj6bg-perl-Text-BibTeX-0.81/share/man/man3 to /nix/store/hz78l19mh7s7a5kgcpvc2xxinn9j0xgd-perl-Text-BibTeX-0.81-devdoc/share/man/man3
rmdir: failed to remove '/nix/store/67ik3454xnvlgmx7fqn4kdzjyphbj6bg-perl-Text-BibTeX-0.81/share/man': Directory not empty
gzipping man pages under /nix/store/67ik3454xnvlgmx7fqn4kdzjyphbj6bg-perl-Text-BibTeX-0.81/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/67ik3454xnvlgmx7fqn4kdzjyphbj6bg-perl-Text-BibTeX-0.81/lib  /nix/store/67ik3454xnvlgmx7fqn4kdzjyphbj6bg-perl-Text-BibTeX-0.81/bin
patching script interpreter paths in /nix/store/67ik3454xnvlgmx7fqn4kdzjyphbj6bg-perl-Text-BibTeX-0.81
gzipping man pages under /nix/store/hz78l19mh7s7a5kgcpvc2xxinn9j0xgd-perl-Text-BibTeX-0.81-devdoc/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/hz78l19mh7s7a5kgcpvc2xxinn9j0xgd-perl-Text-BibTeX-0.81-devdoc
/nix/store/67ik3454xnvlgmx7fqn4kdzjyphbj6bg-perl-Text-BibTeX-0.81
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibtex2html: 1.98 -> 1.99
Date: Tue, 21 Aug 2018 17:34:08 +0000
Message-ID: <45434.c414757804@nixpkgs.nixlore.dev>
In-Reply-To: <45434@nixpkgs.nixlore.dev>
References: <45434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45434#issuecomment-414757804
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45434&attempt_id=16c5429e-2a5b-492d-b62e-8a64f038cef3)

Attempted: bibtex2html

Partial log (click to expand)
```
else \
        cp bibtex2html.byte /nix/store/4ka0crax06gyvm3203g9bzk9d1fms8ia-bibtex2html-1.99/bin/bibtex2html ; \
        cp bib2bib.byte /nix/store/4ka0crax06gyvm3203g9bzk9d1fms8ia-bibtex2html-1.99/bin/bib2bib ; \
fi
post-installation fixup
gzipping man pages under /nix/store/4ka0crax06gyvm3203g9bzk9d1fms8ia-bibtex2html-1.99/share/man/
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/4ka0crax06gyvm3203g9bzk9d1fms8ia-bibtex2html-1.99/bin
patching script interpreter paths in /nix/store/4ka0crax06gyvm3203g9bzk9d1fms8ia-bibtex2html-1.99
/nix/store/4ka0crax06gyvm3203g9bzk9d1fms8ia-bibtex2html-1.99
```

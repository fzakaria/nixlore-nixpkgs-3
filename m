From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 7.0.0 -> 7.1.1
Date: Tue, 13 Feb 2018 11:50:13 +0000
Message-ID: <34924.c365244364@nixpkgs.nixlore.dev>
In-Reply-To: <34924@nixpkgs.nixlore.dev>
References: <34924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34924#issuecomment-365244364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34924&attempt_id=a09e2d53-15fb-41c5-b912-78f8e23d984c)

Partial log (click to expand)
```
if [ -f doc/qpdf-manual.pdf ]; then \
	cp doc/qpdf-manual.pdf /nix/store/snklsgc3nz5plwl3wkghl5pdpvy5glfy-qpdf-7.1.1/share/doc/qpdf; \
fi
cp doc/*.1 /nix/store/snklsgc3nz5plwl3wkghl5pdpvy5glfy-qpdf-7.1.1/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/snklsgc3nz5plwl3wkghl5pdpvy5glfy-qpdf-7.1.1/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/snklsgc3nz5plwl3wkghl5pdpvy5glfy-qpdf-7.1.1/lib  /nix/store/snklsgc3nz5plwl3wkghl5pdpvy5glfy-qpdf-7.1.1/bin
patching script interpreter paths in /nix/store/snklsgc3nz5plwl3wkghl5pdpvy5glfy-qpdf-7.1.1
/nix/store/snklsgc3nz5plwl3wkghl5pdpvy5glfy-qpdf-7.1.1
```

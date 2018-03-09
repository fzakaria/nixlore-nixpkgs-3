From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 7.1.1 -> 8.0.0
Date: Fri, 09 Mar 2018 18:06:24 +0000
Message-ID: <36678.c371895897@nixpkgs.nixlore.dev>
In-Reply-To: <36678@nixpkgs.nixlore.dev>
References: <36678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36678#issuecomment-371895897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36678&attempt_id=2db2a3f9-db6b-44f3-b475-ceb91508bf4a)

Partial log (click to expand)
```
if [ -f doc/qpdf-manual.pdf ]; then \
	cp doc/qpdf-manual.pdf /nix/store/cxpvpmz9i89851phwsykzzclrnwazgi5-qpdf-8.0.0/share/doc/qpdf; \
fi
cp doc/*.1 /nix/store/cxpvpmz9i89851phwsykzzclrnwazgi5-qpdf-8.0.0/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/cxpvpmz9i89851phwsykzzclrnwazgi5-qpdf-8.0.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cxpvpmz9i89851phwsykzzclrnwazgi5-qpdf-8.0.0/lib  /nix/store/cxpvpmz9i89851phwsykzzclrnwazgi5-qpdf-8.0.0/bin
patching script interpreter paths in /nix/store/cxpvpmz9i89851phwsykzzclrnwazgi5-qpdf-8.0.0
/nix/store/cxpvpmz9i89851phwsykzzclrnwazgi5-qpdf-8.0.0
```

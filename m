From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcal: 1.7 -> 1.8
Date: Mon, 12 Mar 2018 18:47:40 +0000
Message-ID: <36873.c372421721@nixpkgs.nixlore.dev>
In-Reply-To: <36873@nixpkgs.nixlore.dev>
References: <36873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36873#issuecomment-372421721
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36873&attempt_id=d779db2f-4c48-4413-ba98-9218129778bb)

Attempted: bcal

Partial log (click to expand)
```
gzip -c bcal.1 > bcal.1.gz
install -m 0644 bcal.1.gz /nix/store/x1swig4ap7yb0hc17y84rprhnkjvdbmm-bcal-1.8/share/man/man1
install -m 0644 README.md /nix/store/x1swig4ap7yb0hc17y84rprhnkjvdbmm-bcal-1.8/share/doc/bcal
rm -f bcal.1.gz
post-installation fixup
gzipping man pages under /nix/store/x1swig4ap7yb0hc17y84rprhnkjvdbmm-bcal-1.8/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x1swig4ap7yb0hc17y84rprhnkjvdbmm-bcal-1.8/bin
patching script interpreter paths in /nix/store/x1swig4ap7yb0hc17y84rprhnkjvdbmm-bcal-1.8
/nix/store/x1swig4ap7yb0hc17y84rprhnkjvdbmm-bcal-1.8
```

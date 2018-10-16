From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.19.0.5 -> 1.19.2
Date: Tue, 16 Oct 2018 07:26:20 +0000
Message-ID: <48534.c430130231@nixpkgs.nixlore.dev>
In-Reply-To: <48534@nixpkgs.nixlore.dev>
References: <48534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48534#issuecomment-430130231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48534&attempt_id=8d887fbf-3867-4329-ab00-5eed5a0e4e20)

Attempted: dpkg

Partial log (click to expand)
```
 /nix/store/9qpi27nfcv411fs5nhvzhpz5irpx3j5b-coreutils-8.30/bin/mkdir -p '/nix/store/d34l21ljqs0lls9np6g7ga124v9pqqvf-dpkg-1.19.2/share/dpkg'
 /nix/store/9qpi27nfcv411fs5nhvzhpz5irpx3j5b-coreutils-8.30/bin/install -c -m 644 data/pie-compile.specs data/pie-link.specs data/no-pie-compile.specs data/no-pie-link.specs data/cputable data/ostable data/abitable data/tupletable '/nix/store/d34l21ljqs0lls9np6g7ga124v9pqqvf-dpkg-1.19.2/share/dpkg'
make[2]: Leaving directory '/private/tmp/nix-build-dpkg-1.19.2.drv-0/dpkg-1.19.2'
make[1]: Leaving directory '/private/tmp/nix-build-dpkg-1.19.2.drv-0/dpkg-1.19.2'
post-installation fixup
gzipping man pages under /nix/store/d34l21ljqs0lls9np6g7ga124v9pqqvf-dpkg-1.19.2/share/man/
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/d34l21ljqs0lls9np6g7ga124v9pqqvf-dpkg-1.19.2/lib  /nix/store/d34l21ljqs0lls9np6g7ga124v9pqqvf-dpkg-1.19.2/bin
patching script interpreter paths in /nix/store/d34l21ljqs0lls9np6g7ga124v9pqqvf-dpkg-1.19.2
/nix/store/d34l21ljqs0lls9np6g7ga124v9pqqvf-dpkg-1.19.2
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obuild: 0.1.8 -> 0.1.10
Date: Tue, 21 Aug 2018 21:30:49 +0000
Message-ID: <45444.c414828360@nixpkgs.nixlore.dev>
In-Reply-To: <45444@nixpkgs.nixlore.dev>
References: <45444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45444#issuecomment-414828360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45444&attempt_id=18a4b121-b4f7-4e45-8cc0-b4fafd82c102)

Attempted: obuild

Partial log (click to expand)
```

real    0m3.964s
user    0m3.625s
sys     0m1.645s
installing
post-installation fixup
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/dl05i62a993byc65jj4md8vbpyh3j2r4-obuild-0.1.10/bin
patching script interpreter paths in /nix/store/dl05i62a993byc65jj4md8vbpyh3j2r4-obuild-0.1.10
/nix/store/dl05i62a993byc65jj4md8vbpyh3j2r4-obuild-0.1.10
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnav: 0.8.3 -> 0.8.4
Date: Thu, 20 Sep 2018 18:04:04 +0000
Message-ID: <47022.c423278803@nixpkgs.nixlore.dev>
In-Reply-To: <47022@nixpkgs.nixlore.dev>
References: <47022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47022#issuecomment-423278803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47022&attempt_id=5427612a-ed89-4c1f-95ed-5259958b4f0a)

Attempted: lnav

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/c4j9v6g8kpgiy2vvcfmax4xn4zzpyf2d-lnav-0.8.4/share/man/man1'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 lnav.1 '/nix/store/c4j9v6g8kpgiy2vvcfmax4xn4zzpyf2d-lnav-0.8.4/share/man/man1'
make[2]: Leaving directory '/private/tmp/nix-build-lnav-0.8.4.drv-0/lnav-0.8.4'
make[1]: Leaving directory '/private/tmp/nix-build-lnav-0.8.4.drv-0/lnav-0.8.4'
post-installation fixup
gzipping man pages under /nix/store/c4j9v6g8kpgiy2vvcfmax4xn4zzpyf2d-lnav-0.8.4/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c4j9v6g8kpgiy2vvcfmax4xn4zzpyf2d-lnav-0.8.4/bin
patching script interpreter paths in /nix/store/c4j9v6g8kpgiy2vvcfmax4xn4zzpyf2d-lnav-0.8.4
/nix/store/c4j9v6g8kpgiy2vvcfmax4xn4zzpyf2d-lnav-0.8.4
```

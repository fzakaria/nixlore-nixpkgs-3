From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdvbpsi: 0.2.2 -> 1.3.2
Date: Tue, 27 Feb 2018 05:26:00 +0000
Message-ID: <35760.c368751856@nixpkgs.nixlore.dev>
In-Reply-To: <35760@nixpkgs.nixlore.dev>
References: <35760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35760#issuecomment-368751856
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35760&attempt_id=1e70bfcc-9aa9-41fd-a89f-8501a5911f44)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/fp4d0dwkpxx4cr4hr138n9aqhc0175mx-libdvbpsi-1.3.2/lib/pkgconfig'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 libdvbpsi.pc '/nix/store/fp4d0dwkpxx4cr4hr138n9aqhc0175mx-libdvbpsi-1.3.2/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-libdvbpsi-1.3.2.drv-0/libdvbpsi-1.3.2'
make[1]: Leaving directory '/private/tmp/nix-build-libdvbpsi-1.3.2.drv-0/libdvbpsi-1.3.2'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fp4d0dwkpxx4cr4hr138n9aqhc0175mx-libdvbpsi-1.3.2/lib
patching script interpreter paths in /nix/store/fp4d0dwkpxx4cr4hr138n9aqhc0175mx-libdvbpsi-1.3.2
/nix/store/fp4d0dwkpxx4cr4hr138n9aqhc0175mx-libdvbpsi-1.3.2
```

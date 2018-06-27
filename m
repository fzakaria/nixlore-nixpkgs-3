From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pHash: init at 0.9.4
Date: Wed, 27 Jun 2018 20:16:48 +0000
Message-ID: <42546.c400814810@nixpkgs.nixlore.dev>
In-Reply-To: <42546@nixpkgs.nixlore.dev>
References: <42546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42546#issuecomment-400814810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42546&attempt_id=3edc627a-1522-4205-90b6-a2a78d7a0aeb)

Attempted: phash

Partial log (click to expand)
```
 /nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c -m 644 pHash-config.h '/nix/store/ypm86zijipijsyy67dkbcmyly6fwns8x-pHash-0.9.4/include'
test -z "/nix/store/ypm86zijipijsyy67dkbcmyly6fwns8x-pHash-0.9.4/lib/pkgconfig" || /nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/mkdir -p "/nix/store/ypm86zijipijsyy67dkbcmyly6fwns8x-pHash-0.9.4/lib/pkgconfig"
 /nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c -m 644 pHash.pc '/nix/store/ypm86zijipijsyy67dkbcmyly6fwns8x-pHash-0.9.4/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-pHash-0.9.4.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-pHash-0.9.4.drv-0/source'
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ypm86zijipijsyy67dkbcmyly6fwns8x-pHash-0.9.4/lib
patching script interpreter paths in /nix/store/ypm86zijipijsyy67dkbcmyly6fwns8x-pHash-0.9.4
/nix/store/ypm86zijipijsyy67dkbcmyly6fwns8x-pHash-0.9.4
```

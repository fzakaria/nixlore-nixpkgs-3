From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: 0.1.50 -> 0.1.52
Date: Thu, 05 Jul 2018 00:35:18 +0000
Message-ID: <43058.c402576396@nixpkgs.nixlore.dev>
In-Reply-To: <43058@nixpkgs.nixlore.dev>
References: <43058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43058#issuecomment-402576396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43058&attempt_id=72f4d689-90e5-4c74-b279-2894e0a275ed)

Attempted: babl

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/mkdir -p '/nix/store/snr7dy32y87kv57fb6jrj4i26mlklnvz-babl-0.1.52/lib/pkgconfig'
 /nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c -m 644 babl.pc '/nix/store/snr7dy32y87kv57fb6jrj4i26mlklnvz-babl-0.1.52/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-babl-0.1.52.drv-0/babl-0.1.52'
make[1]: Leaving directory '/private/tmp/nix-build-babl-0.1.52.drv-0/babl-0.1.52'
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/snr7dy32y87kv57fb6jrj4i26mlklnvz-babl-0.1.52/lib
patching script interpreter paths in /nix/store/snr7dy32y87kv57fb6jrj4i26mlklnvz-babl-0.1.52
/nix/store/snr7dy32y87kv57fb6jrj4i26mlklnvz-babl-0.1.52
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: 0.1.46 -> 0.1.48
Date: Thu, 17 May 2018 19:54:55 +0000
Message-ID: <40699.c389989217@nixpkgs.nixlore.dev>
In-Reply-To: <40699@nixpkgs.nixlore.dev>
References: <40699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40699#issuecomment-389989217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40699&attempt_id=1fdf4f03-b62f-4a25-83b6-07db321e5142)

Attempted: babl

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/mkdir -p '/nix/store/m3vcc6k3c69bf2na881pypv40xl6r4cz-babl-0.1.48/lib/pkgconfig'
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 babl.pc '/nix/store/m3vcc6k3c69bf2na881pypv40xl6r4cz-babl-0.1.48/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-babl-0.1.48.drv-0/babl-0.1.48'
make[1]: Leaving directory '/private/tmp/nix-build-babl-0.1.48.drv-0/babl-0.1.48'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/m3vcc6k3c69bf2na881pypv40xl6r4cz-babl-0.1.48/lib
patching script interpreter paths in /nix/store/m3vcc6k3c69bf2na881pypv40xl6r4cz-babl-0.1.48
/nix/store/m3vcc6k3c69bf2na881pypv40xl6r4cz-babl-0.1.48
```

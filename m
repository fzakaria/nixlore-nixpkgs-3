From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: 0.1.44 -> 0.1.46
Date: Thu, 12 Apr 2018 16:54:47 +0000
Message-ID: <38862.c380873960@nixpkgs.nixlore.dev>
In-Reply-To: <38862@nixpkgs.nixlore.dev>
References: <38862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38862#issuecomment-380873960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38862&attempt_id=1315c710-94a0-419d-9374-b2fc84d22706)

Attempted: babl

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/mkdir -p '/nix/store/xmkqpaq52xwl6gggqxn7mliww2h2fxg0-babl-0.1.46/lib/pkgconfig'
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 babl.pc '/nix/store/xmkqpaq52xwl6gggqxn7mliww2h2fxg0-babl-0.1.46/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-babl-0.1.46.drv-0/babl-0.1.46'
make[1]: Leaving directory '/private/tmp/nix-build-babl-0.1.46.drv-0/babl-0.1.46'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xmkqpaq52xwl6gggqxn7mliww2h2fxg0-babl-0.1.46/lib
patching script interpreter paths in /nix/store/xmkqpaq52xwl6gggqxn7mliww2h2fxg0-babl-0.1.46
/nix/store/xmkqpaq52xwl6gggqxn7mliww2h2fxg0-babl-0.1.46
```

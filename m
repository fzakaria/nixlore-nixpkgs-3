From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] particl-core: 0.16.2.0 -> 0.17.0.2
Date: Mon, 29 Oct 2018 10:57:56 +0000
Message-ID: <48836.c433868718@nixpkgs.nixlore.dev>
In-Reply-To: <48836@nixpkgs.nixlore.dev>
References: <48836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48836#issuecomment-433868718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48836&attempt_id=5260ad5a-11cf-4943-a3d8-43f5a8641501)

Attempted: particl-core

Partial log (click to expand)
```
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/mkdir -p '/nix/store/95a69dxds7nzkfb8kyivm20a6w0xxdpx-particl-core-0.17.0.2/lib/pkgconfig'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 libparticlconsensus.pc '/nix/store/95a69dxds7nzkfb8kyivm20a6w0xxdpx-particl-core-0.17.0.2/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-particl-core-0.17.0.2.drv-0/particl-core-0.17.0.2'
make[1]: Leaving directory '/private/tmp/nix-build-particl-core-0.17.0.2.drv-0/particl-core-0.17.0.2'
post-installation fixup
gzipping man pages under /nix/store/95a69dxds7nzkfb8kyivm20a6w0xxdpx-particl-core-0.17.0.2/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/95a69dxds7nzkfb8kyivm20a6w0xxdpx-particl-core-0.17.0.2/lib  /nix/store/95a69dxds7nzkfb8kyivm20a6w0xxdpx-particl-core-0.17.0.2/bin
patching script interpreter paths in /nix/store/95a69dxds7nzkfb8kyivm20a6w0xxdpx-particl-core-0.17.0.2
/nix/store/95a69dxds7nzkfb8kyivm20a6w0xxdpx-particl-core-0.17.0.2
```

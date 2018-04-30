From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.wireguard: 0.0.20180413 -> 0.0.20180420
Date: Mon, 30 Apr 2018 16:34:05 +0000
Message-ID: <39722.c385453960@nixpkgs.nixlore.dev>
In-Reply-To: <39722@nixpkgs.nixlore.dev>
References: <39722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39722#issuecomment-385453960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39722&attempt_id=4c748d6d-961d-4e76-828d-774916568c0a)

Attempted: linuxPackages.wireguard

Partial log (click to expand)
```
install flags: install
  INSTALL /build/WireGuard-0.0.20180420/src/wireguard.ko
  DEPMOD  4.14.38
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qvz7vrkczmmqr8bmw6hh1jx76q3x8jhh-wireguard-0.0.20180420
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qvz7vrkczmmqr8bmw6hh1jx76q3x8jhh-wireguard-0.0.20180420/lib
patching script interpreter paths in /nix/store/qvz7vrkczmmqr8bmw6hh1jx76q3x8jhh-wireguard-0.0.20180420
checking for references to /build in /nix/store/qvz7vrkczmmqr8bmw6hh1jx76q3x8jhh-wireguard-0.0.20180420...
/nix/store/qvz7vrkczmmqr8bmw6hh1jx76q3x8jhh-wireguard-0.0.20180420
```

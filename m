From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180708 -> 0.0.20180802
Date: Wed, 08 Aug 2018 23:09:01 +0000
Message-ID: <44490.c411582423@nixpkgs.nixlore.dev>
In-Reply-To: <44490@nixpkgs.nixlore.dev>
References: <44490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44490#issuecomment-411582423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44490&attempt_id=75a0c076-0c8f-4e77-a245-6c0d1c9cd7d0)

Attempted: linuxPackages.wireguard

Partial log (click to expand)
```
install flags: install
  INSTALL /build/source/src/wireguard.ko
  DEPMOD  4.14.61
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/27sgxjqmixz876z5pjs11hfnwg0xshy3-wireguard-0.0.20180802
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/27sgxjqmixz876z5pjs11hfnwg0xshy3-wireguard-0.0.20180802/lib
patching script interpreter paths in /nix/store/27sgxjqmixz876z5pjs11hfnwg0xshy3-wireguard-0.0.20180802
checking for references to /build in /nix/store/27sgxjqmixz876z5pjs11hfnwg0xshy3-wireguard-0.0.20180802...
/nix/store/27sgxjqmixz876z5pjs11hfnwg0xshy3-wireguard-0.0.20180802
```

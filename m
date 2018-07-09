From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: 5.2.8 -> 5.2.12 (18.03)
Date: Mon, 09 Jul 2018 20:47:57 +0000
Message-ID: <43237.c403615139@nixpkgs.nixlore.dev>
In-Reply-To: <43237@nixpkgs.nixlore.dev>
References: <43237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43237#issuecomment-403615139
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43237&attempt_id=7ebcbb59-0c23-4090-99eb-5fdac5ff13ae)

Attempted: virtualbox, linuxPackages.virtualbox

Partial log (click to expand)
```
  DEPMOD  4.14.54
make: Leaving directory '/nix/store/khs5al82iv9bn53hv0dbn6yl44yb1wc6-linux-4.14.54-dev/lib/modules/4.14.54/build'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/al95rv6hf1xlgbaxrybi5al08zppq8rz-virtualbox-modules-5.2.12-4.14.54
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/al95rv6hf1xlgbaxrybi5al08zppq8rz-virtualbox-modules-5.2.12-4.14.54/lib
patching script interpreter paths in /nix/store/al95rv6hf1xlgbaxrybi5al08zppq8rz-virtualbox-modules-5.2.12-4.14.54
checking for references to /build in /nix/store/al95rv6hf1xlgbaxrybi5al08zppq8rz-virtualbox-modules-5.2.12-4.14.54...
/nix/store/z8l8zpnv502n6yiqhpnyk2a3p9j4w7x9-virtualbox-5.2.12
/nix/store/al95rv6hf1xlgbaxrybi5al08zppq8rz-virtualbox-modules-5.2.12-4.14.54
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abi-compliance-checker: init at 2.3
Date: Wed, 26 Sep 2018 20:36:57 +0000
Message-ID: <47408.c424861059@nixpkgs.nixlore.dev>
In-Reply-To: <47408@nixpkgs.nixlore.dev>
References: <47408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47408#issuecomment-424861059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47408&attempt_id=065f6af6-d0bc-4012-b790-e06c0f9c37f0)

Attempted: abi-compliance-checker, abi-dumper, vtable-dumper

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bp8g6pzv3kafbvv3h6ma04dmc29dgmsd-abi-compliance-checker-2.3
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bp8g6pzv3kafbvv3h6ma04dmc29dgmsd-abi-compliance-checker-2.3/bin
patching script interpreter paths in /nix/store/bp8g6pzv3kafbvv3h6ma04dmc29dgmsd-abi-compliance-checker-2.3
/nix/store/bp8g6pzv3kafbvv3h6ma04dmc29dgmsd-abi-compliance-checker-2.3/bin/abi-compliance-checker: interpreter directive changed from "/usr/bin/perl" to "/nix/store/kdbzhdzm43r58smfx29x3233dagihxp5-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/bp8g6pzv3kafbvv3h6ma04dmc29dgmsd-abi-compliance-checker-2.3...
/nix/store/bp8g6pzv3kafbvv3h6ma04dmc29dgmsd-abi-compliance-checker-2.3
/nix/store/ibsbv4v0apjwhdcb8a0xsx9q5z4kgy14-abi-dumper-1.1
/nix/store/l2axf7amp6c87ry4gvg426cpb4244sbw-vtable-dumper-1.2
```

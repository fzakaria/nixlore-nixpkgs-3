From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abi-compliance-checker: init at 2.3
Date: Wed, 26 Sep 2018 20:17:35 +0000
Message-ID: <47408.c424855226@nixpkgs.nixlore.dev>
In-Reply-To: <47408@nixpkgs.nixlore.dev>
References: <47408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47408#issuecomment-424855226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47408&attempt_id=960c1413-7060-409e-9770-1070796402e6)

Attempted: abi-compliance-checker

Partial log (click to expand)
```
-- Installing /nix/store/bp8g6pzv3kafbvv3h6ma04dmc29dgmsd-abi-compliance-checker-2.3/share/abi-compliance-checker
WARNING: your PATH variable doesn't include '/nix/store/bp8g6pzv3kafbvv3h6ma04dmc29dgmsd-abi-compliance-checker-2.3/bin'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bp8g6pzv3kafbvv3h6ma04dmc29dgmsd-abi-compliance-checker-2.3
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bp8g6pzv3kafbvv3h6ma04dmc29dgmsd-abi-compliance-checker-2.3/bin
patching script interpreter paths in /nix/store/bp8g6pzv3kafbvv3h6ma04dmc29dgmsd-abi-compliance-checker-2.3
/nix/store/bp8g6pzv3kafbvv3h6ma04dmc29dgmsd-abi-compliance-checker-2.3/bin/abi-compliance-checker: interpreter directive changed from "/usr/bin/perl" to "/nix/store/kdbzhdzm43r58smfx29x3233dagihxp5-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/bp8g6pzv3kafbvv3h6ma04dmc29dgmsd-abi-compliance-checker-2.3...
/nix/store/bp8g6pzv3kafbvv3h6ma04dmc29dgmsd-abi-compliance-checker-2.3
```

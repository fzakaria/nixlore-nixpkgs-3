From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circleci-cli: 0.1.0 -> 0.1.2307
Date: Thu, 20 Sep 2018 14:27:14 +0000
Message-ID: <46983.c423204029@nixpkgs.nixlore.dev>
In-Reply-To: <46983@nixpkgs.nixlore.dev>
References: <46983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46983#issuecomment-423204029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46983&attempt_id=4227e1c1-e0ea-45a7-8f83-346b2c9d1429)

Attempted: circleci-cli

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pi190zl603j9d5c87c4k4b009n2w4irj-circleci-cli-0.1.2307-bin
shrinking /nix/store/pi190zl603j9d5c87c4k4b009n2w4irj-circleci-cli-0.1.2307-bin/bin/circleci-cli
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pi190zl603j9d5c87c4k4b009n2w4irj-circleci-cli-0.1.2307-bin/bin
patching script interpreter paths in /nix/store/pi190zl603j9d5c87c4k4b009n2w4irj-circleci-cli-0.1.2307-bin
checking for references to /build in /nix/store/pi190zl603j9d5c87c4k4b009n2w4irj-circleci-cli-0.1.2307-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/pi190zl603j9d5c87c4k4b009n2w4irj-circleci-cli-0.1.2307-bin
```

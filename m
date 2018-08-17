From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proselint: 0.10.0 -> 0.10.2
Date: Fri, 17 Aug 2018 02:44:01 +0000
Message-ID: <45170.c413741672@nixpkgs.nixlore.dev>
In-Reply-To: <45170@nixpkgs.nixlore.dev>
References: <45170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45170#issuecomment-413741672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45170&attempt_id=2d75adb6-2d00-47f7-8952-9c985667af90)

Attempted: proselint

Partial log (click to expand)
```
Successfully installed proselint-0.10.2
/build/proselint-0.10.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lhijznry7qh04gbrqim9byiangpvmpj5-proselint-0.10.2
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lhijznry7qh04gbrqim9byiangpvmpj5-proselint-0.10.2/lib  /nix/store/lhijznry7qh04gbrqim9byiangpvmpj5-proselint-0.10.2/bin
patching script interpreter paths in /nix/store/lhijznry7qh04gbrqim9byiangpvmpj5-proselint-0.10.2
checking for references to /build in /nix/store/lhijznry7qh04gbrqim9byiangpvmpj5-proselint-0.10.2...
wrapping `/nix/store/lhijznry7qh04gbrqim9byiangpvmpj5-proselint-0.10.2/bin/proselint'...
/nix/store/lhijznry7qh04gbrqim9byiangpvmpj5-proselint-0.10.2
```

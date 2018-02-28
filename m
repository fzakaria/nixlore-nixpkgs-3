From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 5.2.3 -> 6.0.1
Date: Wed, 28 Feb 2018 12:41:44 +0000
Message-ID: <35969.c369227560@nixpkgs.nixlore.dev>
In-Reply-To: <35969@nixpkgs.nixlore.dev>
References: <35969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35969#issuecomment-369227560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35969&attempt_id=b6d565f2-4679-4588-93e6-5b114f8366cc)

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x7wpiazj0pdvc4h74h4k5q8y054nhhib-pmd-6.0.1
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x7wpiazj0pdvc4h74h4k5q8y054nhhib-pmd-6.0.1/lib  /nix/store/x7wpiazj0pdvc4h74h4k5q8y054nhhib-pmd-6.0.1/bin
patching script interpreter paths in /nix/store/x7wpiazj0pdvc4h74h4k5q8y054nhhib-pmd-6.0.1
/nix/store/x7wpiazj0pdvc4h74h4k5q8y054nhhib-pmd-6.0.1/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/x7wpiazj0pdvc4h74h4k5q8y054nhhib-pmd-6.0.1...
/nix/store/x7wpiazj0pdvc4h74h4k5q8y054nhhib-pmd-6.0.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jxrlib: init at 1.1
Date: Sun, 11 Nov 2018 20:18:05 +0000
Message-ID: <50247.c437701139@nixpkgs.nixlore.dev>
In-Reply-To: <50247@nixpkgs.nixlore.dev>
References: <50247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50247#issuecomment-437701139
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50247&attempt_id=f2459996-144c-4ff1-8dc1-1f5c9ac6f925)

Attempted: jxrlib

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hz6g3apks11d1zkhsjcqcc1ssc19s1vn-jxrlib-1.1
shrinking /nix/store/hz6g3apks11d1zkhsjcqcc1ssc19s1vn-jxrlib-1.1/lib/libjxrglue.so
shrinking /nix/store/hz6g3apks11d1zkhsjcqcc1ssc19s1vn-jxrlib-1.1/lib/libjpegxr.so
shrinking /nix/store/hz6g3apks11d1zkhsjcqcc1ssc19s1vn-jxrlib-1.1/bin/JxrEncApp
shrinking /nix/store/hz6g3apks11d1zkhsjcqcc1ssc19s1vn-jxrlib-1.1/bin/JxrDecApp
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hz6g3apks11d1zkhsjcqcc1ssc19s1vn-jxrlib-1.1/lib  /nix/store/hz6g3apks11d1zkhsjcqcc1ssc19s1vn-jxrlib-1.1/bin
patching script interpreter paths in /nix/store/hz6g3apks11d1zkhsjcqcc1ssc19s1vn-jxrlib-1.1
checking for references to /build in /nix/store/hz6g3apks11d1zkhsjcqcc1ssc19s1vn-jxrlib-1.1...
/nix/store/hz6g3apks11d1zkhsjcqcc1ssc19s1vn-jxrlib-1.1
```

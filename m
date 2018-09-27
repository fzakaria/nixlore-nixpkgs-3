From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abi-compliance-checker: init at 2.3
Date: Thu, 27 Sep 2018 04:14:56 +0000
Message-ID: <47408.c424953659@nixpkgs.nixlore.dev>
In-Reply-To: <47408@nixpkgs.nixlore.dev>
References: <47408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47408#issuecomment-424953659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47408&attempt_id=287a04c0-8e01-488d-b7dd-8d617df1a041)

Attempted: abi-compliance-checker, abi-dumper, vtable-dumper

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4shihrk2q3qa4man4gv06g8nl258p154-abi-compliance-checker-2.3
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4shihrk2q3qa4man4gv06g8nl258p154-abi-compliance-checker-2.3/bin
patching script interpreter paths in /nix/store/4shihrk2q3qa4man4gv06g8nl258p154-abi-compliance-checker-2.3
/nix/store/4shihrk2q3qa4man4gv06g8nl258p154-abi-compliance-checker-2.3/bin/abi-compliance-checker: interpreter directive changed from "/usr/bin/perl" to "/nix/store/w48isnsy2535w5iry1xzw9rbsd5sxfsn-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/4shihrk2q3qa4man4gv06g8nl258p154-abi-compliance-checker-2.3...
/nix/store/4shihrk2q3qa4man4gv06g8nl258p154-abi-compliance-checker-2.3
/nix/store/swykif9l5yb937z293a2kcxizpi9wvyz-abi-dumper-1.1
/nix/store/zffansmsm4ki28xa9x11pjpxyhk7y5v3-vtable-dumper-1.2
```

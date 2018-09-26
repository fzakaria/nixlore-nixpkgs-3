From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abi-compliance-checker: init at 2.3
Date: Wed, 26 Sep 2018 20:18:39 +0000
Message-ID: <47408.c424855527@nixpkgs.nixlore.dev>
In-Reply-To: <47408@nixpkgs.nixlore.dev>
References: <47408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47408#issuecomment-424855527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47408&attempt_id=9530f035-f321-4d7a-8930-e69a4c1e74b7)

Attempted: abi-compliance-checker

Partial log (click to expand)
```
-- Installing /nix/store/gg2bygk1inkqzjgkmv0wqvfbsmcz2lqm-abi-compliance-checker-2.3/share/abi-compliance-checker
WARNING: your PATH variable doesn't include '/nix/store/gg2bygk1inkqzjgkmv0wqvfbsmcz2lqm-abi-compliance-checker-2.3/bin'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gg2bygk1inkqzjgkmv0wqvfbsmcz2lqm-abi-compliance-checker-2.3
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gg2bygk1inkqzjgkmv0wqvfbsmcz2lqm-abi-compliance-checker-2.3/bin
patching script interpreter paths in /nix/store/gg2bygk1inkqzjgkmv0wqvfbsmcz2lqm-abi-compliance-checker-2.3
/nix/store/gg2bygk1inkqzjgkmv0wqvfbsmcz2lqm-abi-compliance-checker-2.3/bin/abi-compliance-checker: interpreter directive changed from "/usr/bin/perl" to "/nix/store/w48isnsy2535w5iry1xzw9rbsd5sxfsn-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/gg2bygk1inkqzjgkmv0wqvfbsmcz2lqm-abi-compliance-checker-2.3...
/nix/store/gg2bygk1inkqzjgkmv0wqvfbsmcz2lqm-abi-compliance-checker-2.3
```

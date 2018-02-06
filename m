From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcunit: 3.0 -> 3.0.2
Date: Tue, 06 Feb 2018 15:12:18 +0000
Message-ID: <34669.c363452178@nixpkgs.nixlore.dev>
In-Reply-To: <34669@nixpkgs.nixlore.dev>
References: <34669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34669#issuecomment-363452178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34669&attempt_id=2daff98d-0c84-41c8-a6d8-8587ca24da50)

Partial log (click to expand)
```
-- Installing: /nix/store/ddc1p6v0h4grnfr5vbvpx8j9zxmxbxyk-bcunit-3.0.2/share/BCUnit/Memory-Dump.dtd
-- Installing: /nix/store/ddc1p6v0h4grnfr5vbvpx8j9zxmxbxyk-bcunit-3.0.2/share/BCUnit/Memory-Dump.xsl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ddc1p6v0h4grnfr5vbvpx8j9zxmxbxyk-bcunit-3.0.2
shrinking /nix/store/ddc1p6v0h4grnfr5vbvpx8j9zxmxbxyk-bcunit-3.0.2/lib/libbcunit.so.1.0.1
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ddc1p6v0h4grnfr5vbvpx8j9zxmxbxyk-bcunit-3.0.2/lib
patching script interpreter paths in /nix/store/ddc1p6v0h4grnfr5vbvpx8j9zxmxbxyk-bcunit-3.0.2
checking for references to /build in /nix/store/ddc1p6v0h4grnfr5vbvpx8j9zxmxbxyk-bcunit-3.0.2...
/nix/store/ddc1p6v0h4grnfr5vbvpx8j9zxmxbxyk-bcunit-3.0.2
```

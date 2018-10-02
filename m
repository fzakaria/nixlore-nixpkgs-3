From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: 1.6 -> 1.7
Date: Tue, 02 Oct 2018 10:27:15 +0000
Message-ID: <47654.c426225037@nixpkgs.nixlore.dev>
In-Reply-To: <47654@nixpkgs.nixlore.dev>
References: <47654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47654#issuecomment-426225037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47654&attempt_id=4f7bcf85-b64c-4fe4-a1bb-ea006cfe279e)

Attempted: autorandr

Partial log (click to expand)
```
    udevadm control --reload-rules

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wr5chpl569i7ylxqw5jsiwjj2q2n11c4-autorandr-1.7
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wr5chpl569i7ylxqw5jsiwjj2q2n11c4-autorandr-1.7/lib  /nix/store/wr5chpl569i7ylxqw5jsiwjj2q2n11c4-autorandr-1.7/bin
patching script interpreter paths in /nix/store/wr5chpl569i7ylxqw5jsiwjj2q2n11c4-autorandr-1.7
/nix/store/wr5chpl569i7ylxqw5jsiwjj2q2n11c4-autorandr-1.7/bin/autorandr: interpreter directive changed from "/usr/bin/env python" to "/nix/store/965nqm136r3b11s4qv2kxflzm0czpjrk-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/wr5chpl569i7ylxqw5jsiwjj2q2n11c4-autorandr-1.7...
/nix/store/wr5chpl569i7ylxqw5jsiwjj2q2n11c4-autorandr-1.7
```

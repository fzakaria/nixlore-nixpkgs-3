From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: 1.47.5 -> 1.47.6
Date: Fri, 09 Mar 2018 05:04:30 +0000
Message-ID: <36593.c371714441@nixpkgs.nixlore.dev>
In-Reply-To: <36593@nixpkgs.nixlore.dev>
References: <36593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36593#issuecomment-371714441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36593&attempt_id=046b99d5-b0e8-4abf-8268-6988f17ca059)

Partial log (click to expand)
```
mkdir -p -- /nix/store/92cz18n9rswc2dbr5dvmiw5ga79fqlcx-help2man-1.47.6/share/man/el/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/92cz18n9rswc2dbr5dvmiw5ga79fqlcx-help2man-1.47.6
shrinking /nix/store/92cz18n9rswc2dbr5dvmiw5ga79fqlcx-help2man-1.47.6/lib/help2man/bindtextdomain.so
gzipping man pages under /nix/store/92cz18n9rswc2dbr5dvmiw5ga79fqlcx-help2man-1.47.6/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/92cz18n9rswc2dbr5dvmiw5ga79fqlcx-help2man-1.47.6/lib  /nix/store/92cz18n9rswc2dbr5dvmiw5ga79fqlcx-help2man-1.47.6/bin
patching script interpreter paths in /nix/store/92cz18n9rswc2dbr5dvmiw5ga79fqlcx-help2man-1.47.6
checking for references to /build in /nix/store/92cz18n9rswc2dbr5dvmiw5ga79fqlcx-help2man-1.47.6...
/nix/store/92cz18n9rswc2dbr5dvmiw5ga79fqlcx-help2man-1.47.6
```

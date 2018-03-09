From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matio: 1.5.10 -> 1.5.11
Date: Fri, 09 Mar 2018 08:26:53 +0000
Message-ID: <36616.c371746045@nixpkgs.nixlore.dev>
In-Reply-To: <36616@nixpkgs.nixlore.dev>
References: <36616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36616#issuecomment-371746045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36616&attempt_id=4bae92c0-5c10-4b66-993e-7de113594d72)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l76jr0kjfm9gk2i72awcr7qflyhrhibd-matio-1.5.11
shrinking /nix/store/l76jr0kjfm9gk2i72awcr7qflyhrhibd-matio-1.5.11/bin/matdump
shrinking /nix/store/l76jr0kjfm9gk2i72awcr7qflyhrhibd-matio-1.5.11/lib/libmatio.so.4.4.0
gzipping man pages under /nix/store/l76jr0kjfm9gk2i72awcr7qflyhrhibd-matio-1.5.11/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l76jr0kjfm9gk2i72awcr7qflyhrhibd-matio-1.5.11/lib  /nix/store/l76jr0kjfm9gk2i72awcr7qflyhrhibd-matio-1.5.11/bin
patching script interpreter paths in /nix/store/l76jr0kjfm9gk2i72awcr7qflyhrhibd-matio-1.5.11
checking for references to /build in /nix/store/l76jr0kjfm9gk2i72awcr7qflyhrhibd-matio-1.5.11...
/nix/store/l76jr0kjfm9gk2i72awcr7qflyhrhibd-matio-1.5.11
```

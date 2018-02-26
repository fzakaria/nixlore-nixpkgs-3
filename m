From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envconsul: 0.6.2 -> 0.7.3
Date: Mon, 26 Feb 2018 06:44:36 +0000
Message-ID: <35632.c368405494@nixpkgs.nixlore.dev>
In-Reply-To: <35632@nixpkgs.nixlore.dev>
References: <35632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35632#issuecomment-368405494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35632&attempt_id=d7fde98f-e930-43d8-8a98-964ed0773629)

Partial log (click to expand)
```
shrinking /nix/store/sakj27jaiblxh2sf0hhdh0smz4cbbyl5-envconsul-0.7.3-bin/bin/envconsul
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sakj27jaiblxh2sf0hhdh0smz4cbbyl5-envconsul-0.7.3-bin/bin
patching script interpreter paths in /nix/store/sakj27jaiblxh2sf0hhdh0smz4cbbyl5-envconsul-0.7.3-bin
checking for references to /build in /nix/store/sakj27jaiblxh2sf0hhdh0smz4cbbyl5-envconsul-0.7.3-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/b7zn8f8cm2lba59libmpwj79bcldr2w1-envconsul-0.7.3
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/b7zn8f8cm2lba59libmpwj79bcldr2w1-envconsul-0.7.3
checking for references to /build in /nix/store/b7zn8f8cm2lba59libmpwj79bcldr2w1-envconsul-0.7.3...
/nix/store/sakj27jaiblxh2sf0hhdh0smz4cbbyl5-envconsul-0.7.3-bin
```

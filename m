From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkeyboard_config: 2.22 -> 2.23.1
Date: Sun, 01 Apr 2018 04:09:33 +0000
Message-ID: <37578.c377742299@nixpkgs.nixlore.dev>
In-Reply-To: <37578@nixpkgs.nixlore.dev>
References: <37578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37578#issuecomment-377742299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37578&attempt_id=e2ae675f-efb1-46cc-ad84-9c9cb359da75)

Attempted: xkeyboard_config

Partial log (click to expand)
```
 /nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/install -c -m 644 xkeyboard-config.pc '/nix/store/z4615zjcm0acbpw2nrial9ma0cs0snx8-xkeyboard-config-2.23.1/share/pkgconfig'
make[2]: Leaving directory '/build/xkeyboard-config-2.23.1'
make[1]: Leaving directory '/build/xkeyboard-config-2.23.1'
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z4615zjcm0acbpw2nrial9ma0cs0snx8-xkeyboard-config-2.23.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4615zjcm0acbpw2nrial9ma0cs0snx8-xkeyboard-config-2.23.1/lib
patching script interpreter paths in /nix/store/z4615zjcm0acbpw2nrial9ma0cs0snx8-xkeyboard-config-2.23.1
checking for references to /build in /nix/store/z4615zjcm0acbpw2nrial9ma0cs0snx8-xkeyboard-config-2.23.1...
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kore: fix build with gcc7
Date: Sat, 10 Mar 2018 18:00:38 +0000
Message-ID: <36763.c372050189@nixpkgs.nixlore.dev>
In-Reply-To: <36763@nixpkgs.nixlore.dev>
References: <36763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36763#issuecomment-372050189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36763&attempt_id=d4dc7840-2e9d-4a3e-be83-0f96908f24f7)

Partial log (click to expand)
```
install -m 555 kore /nix/store/f0sh0xpg73j241h4nppa0k6vy62acnf4-kore-2.0.0/bin/kore
install -m 644 includes/*.h /nix/store/f0sh0xpg73j241h4nppa0k6vy62acnf4-kore-2.0.0/include/kore
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f0sh0xpg73j241h4nppa0k6vy62acnf4-kore-2.0.0
shrinking /nix/store/f0sh0xpg73j241h4nppa0k6vy62acnf4-kore-2.0.0/bin/kore
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f0sh0xpg73j241h4nppa0k6vy62acnf4-kore-2.0.0/bin
patching script interpreter paths in /nix/store/f0sh0xpg73j241h4nppa0k6vy62acnf4-kore-2.0.0
checking for references to /build in /nix/store/f0sh0xpg73j241h4nppa0k6vy62acnf4-kore-2.0.0...
/nix/store/f0sh0xpg73j241h4nppa0k6vy62acnf4-kore-2.0.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libexttextcat: 3.4.1 -> 3.4.5
Date: Tue, 27 Feb 2018 05:29:50 +0000
Message-ID: <35765.c368752389@nixpkgs.nixlore.dev>
In-Reply-To: <35765@nixpkgs.nixlore.dev>
References: <35765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35765#issuecomment-368752389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35765&attempt_id=01ef4da5-b268-4174-aa12-4123d4ac59e6)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libexttextcat-3.4.5'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zf9xjmqc1ganjh304b8smahbkgckansr-libexttextcat-3.4.5
shrinking /nix/store/zf9xjmqc1ganjh304b8smahbkgckansr-libexttextcat-3.4.5/bin/createfp
shrinking /nix/store/zf9xjmqc1ganjh304b8smahbkgckansr-libexttextcat-3.4.5/lib/libexttextcat-2.0.so.0.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zf9xjmqc1ganjh304b8smahbkgckansr-libexttextcat-3.4.5/lib  /nix/store/zf9xjmqc1ganjh304b8smahbkgckansr-libexttextcat-3.4.5/bin
patching script interpreter paths in /nix/store/zf9xjmqc1ganjh304b8smahbkgckansr-libexttextcat-3.4.5
checking for references to /build in /nix/store/zf9xjmqc1ganjh304b8smahbkgckansr-libexttextcat-3.4.5...
/nix/store/zf9xjmqc1ganjh304b8smahbkgckansr-libexttextcat-3.4.5
```

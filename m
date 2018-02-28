From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundtouch: 1.9.2 -> 2.0.0
Date: Wed, 28 Feb 2018 17:35:25 +0000
Message-ID: <36028.c369318428@nixpkgs.nixlore.dev>
In-Reply-To: <36028@nixpkgs.nixlore.dev>
References: <36028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36028#issuecomment-369318428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36028&attempt_id=34f86951-76a6-45fd-911c-afec3110911d)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/soundtouch'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zl8g69ayvnaic34jxcys8vxqas8n0isy-soundtouch-2.0.0
shrinking /nix/store/zl8g69ayvnaic34jxcys8vxqas8n0isy-soundtouch-2.0.0/bin/soundstretch
shrinking /nix/store/zl8g69ayvnaic34jxcys8vxqas8n0isy-soundtouch-2.0.0/lib/libSoundTouch.so.1.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zl8g69ayvnaic34jxcys8vxqas8n0isy-soundtouch-2.0.0/lib  /nix/store/zl8g69ayvnaic34jxcys8vxqas8n0isy-soundtouch-2.0.0/bin
patching script interpreter paths in /nix/store/zl8g69ayvnaic34jxcys8vxqas8n0isy-soundtouch-2.0.0
checking for references to /build in /nix/store/zl8g69ayvnaic34jxcys8vxqas8n0isy-soundtouch-2.0.0...
/nix/store/zl8g69ayvnaic34jxcys8vxqas8n0isy-soundtouch-2.0.0
```

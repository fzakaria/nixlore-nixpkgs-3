From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodplug: 0.8.8.5 -> 0.8.9.0
Date: Tue, 27 Feb 2018 05:52:16 +0000
Message-ID: <35790.c368755907@nixpkgs.nixlore.dev>
In-Reply-To: <35790@nixpkgs.nixlore.dev>
References: <35790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35790#issuecomment-368755907
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35790&attempt_id=361f64be-2e90-410a-ad0e-9a38485d74aa)

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libmodplug-0.8.9.0'
make[1]: Leaving directory '/build/libmodplug-0.8.9.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yykbsxqa135hvkycaz01pws1ihg84p8f-libmodplug-0.8.9.0
shrinking /nix/store/yykbsxqa135hvkycaz01pws1ihg84p8f-libmodplug-0.8.9.0/lib/libmodplug.so.1.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yykbsxqa135hvkycaz01pws1ihg84p8f-libmodplug-0.8.9.0/lib
patching script interpreter paths in /nix/store/yykbsxqa135hvkycaz01pws1ihg84p8f-libmodplug-0.8.9.0
checking for references to /build in /nix/store/yykbsxqa135hvkycaz01pws1ihg84p8f-libmodplug-0.8.9.0...
/nix/store/yykbsxqa135hvkycaz01pws1ihg84p8f-libmodplug-0.8.9.0
```

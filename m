From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimg: 2.7.4 -> 2.7.5
Date: Tue, 17 Jul 2018 15:18:46 +0000
Message-ID: <43668.c405620465@nixpkgs.nixlore.dev>
In-Reply-To: <43668@nixpkgs.nixlore.dev>
References: <43668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43668#issuecomment-405620465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43668&attempt_id=0f42e5ea-ee70-4690-9aa5-b2035a93b458)

Attempted: zimg

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/40aybfj45mfwdcyvnc7ajq2i30ci71gg-zimg-2.7.5
shrinking /nix/store/40aybfj45mfwdcyvnc7ajq2i30ci71gg-zimg-2.7.5/lib/libzimg.so.2.0.0
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/40aybfj45mfwdcyvnc7ajq2i30ci71gg-zimg-2.7.5/lib
patching script interpreter paths in /nix/store/40aybfj45mfwdcyvnc7ajq2i30ci71gg-zimg-2.7.5
checking for references to /build in /nix/store/40aybfj45mfwdcyvnc7ajq2i30ci71gg-zimg-2.7.5...
/nix/store/40aybfj45mfwdcyvnc7ajq2i30ci71gg-zimg-2.7.5
```

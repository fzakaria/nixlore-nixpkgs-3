From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.mpack: fix hash
Date: Fri, 13 Apr 2018 19:09:51 +0000
Message-ID: <38912.c381234443@nixpkgs.nixlore.dev>
In-Reply-To: <38912@nixpkgs.nixlore.dev>
References: <38912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38912#issuecomment-381234443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38912&attempt_id=bd77e108-fac4-4f13-873e-96886a2617ed)

Attempted: luaPackages.mpack

Partial log (click to expand)
```
mkdir -p "/nix/store/nl11n2227kfbvmmrms58v91f2c2m3mr0-lua5.2-mpack-1.0.7/lib/lua/5.2"
install -Dm755 mpack.so "/nix/store/nl11n2227kfbvmmrms58v91f2c2m3mr0-lua5.2-mpack-1.0.7/lib/lua/5.2/mpack.so"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nl11n2227kfbvmmrms58v91f2c2m3mr0-lua5.2-mpack-1.0.7
shrinking /nix/store/nl11n2227kfbvmmrms58v91f2c2m3mr0-lua5.2-mpack-1.0.7/lib/lua/5.2/mpack.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nl11n2227kfbvmmrms58v91f2c2m3mr0-lua5.2-mpack-1.0.7/lib 
patching script interpreter paths in /nix/store/nl11n2227kfbvmmrms58v91f2c2m3mr0-lua5.2-mpack-1.0.7
checking for references to /build in /nix/store/nl11n2227kfbvmmrms58v91f2c2m3mr0-lua5.2-mpack-1.0.7...
/nix/store/nl11n2227kfbvmmrms58v91f2c2m3mr0-lua5.2-mpack-1.0.7
```

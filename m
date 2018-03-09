From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstrophe: 0.9.1 -> 0.9.2
Date: Fri, 09 Mar 2018 07:21:48 +0000
Message-ID: <36611.c371733998@nixpkgs.nixlore.dev>
In-Reply-To: <36611@nixpkgs.nixlore.dev>
References: <36611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36611#issuecomment-371733998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36611&attempt_id=45c0e307-7bba-4220-bc07-31745025d5ad)

Partial log (click to expand)
```
 /nix/store/cb3slv3szhp46xkrczqw7mscy5mnk64l-coreutils-8.29/bin/install -c -m 644 libstrophe.pc '/nix/store/gc20iqfsfjj6c9ikgz06k3rk3597h22q-libstrophe-0.9.2/lib/pkgconfig'
make[1]: Leaving directory '/tmp/nix-build-libstrophe-0.9.2.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gc20iqfsfjj6c9ikgz06k3rk3597h22q-libstrophe-0.9.2
shrinking /nix/store/gc20iqfsfjj6c9ikgz06k3rk3597h22q-libstrophe-0.9.2/lib/libstrophe.so.0.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gc20iqfsfjj6c9ikgz06k3rk3597h22q-libstrophe-0.9.2/lib 
patching script interpreter paths in /nix/store/gc20iqfsfjj6c9ikgz06k3rk3597h22q-libstrophe-0.9.2
checking for references to /tmp/nix-build-libstrophe-0.9.2.drv-0 in /nix/store/gc20iqfsfjj6c9ikgz06k3rk3597h22q-libstrophe-0.9.2...
/nix/store/gc20iqfsfjj6c9ikgz06k3rk3597h22q-libstrophe-0.9.2
```

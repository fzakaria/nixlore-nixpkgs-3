From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: drop compiler version 8.4.2; we prefer 8.4.3
Date: Sun, 17 Jun 2018 10:03:11 +0000
Message-ID: <42123.c397868126@nixpkgs.nixlore.dev>
In-Reply-To: <42123@nixpkgs.nixlore.dev>
References: <42123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42123#issuecomment-397868126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42123&attempt_id=16728438-b349-4ce9-a5cf-602d0212f65c)

Attempted: haskell.compiler.ghcjs84

Partial log (click to expand)
```
[ 58 of 221] Compiling Distribution.Types.ExecutableScope ( Distribution/Types/ExecutableScope.hs, dist/build/Distribution/Types/ExecutableScope.js_p_o )
[ 59 of 221] Compiling Distribution.Types.ComponentId ( Distribution/Types/ComponentId.hs, dist/build/Distribution/Types/ComponentId.js_p_o )
[ 60 of 221] Compiling Distribution.Types.BuildType ( Distribution/Types/BuildType.hs, dist/build/Distribution/Types/BuildType.js_p_o )
[ 61 of 221] Compiling Distribution.Types.AbiHash ( Distribution/Types/AbiHash.hs, dist/build/Distribution/Types/AbiHash.js_p_o )
[ 62 of 221] Compiling Distribution.System ( Distribution/System.hs, dist/build/Distribution/System.js_p_o )
[ 63 of 221] Compiling Distribution.SPDX.LicenseReference ( Distribution/SPDX/LicenseReference.hs, dist/build/Distribution/SPDX/LicenseReference.js_p_o )
[ 64 of 221] Compiling Distribution.SPDX.LicenseId ( Distribution/SPDX/LicenseId.hs, dist/build/Distribution/SPDX/LicenseId.js_p_o )
[ 65 of 221] Compiling Distribution.SPDX.LicenseExceptionId ( Distribution/SPDX/LicenseExceptionId.hs, dist/build/Distribution/SPDX/LicenseExceptionId.js_p_o )
building of '/nix/store/hzqjc3x4zq663r4mg6807xa7cc8svx5v-ghcjs-8.4.0.1.drv' timed out after 1800 seconds
error: build of '/nix/store/hzqjc3x4zq663r4mg6807xa7cc8svx5v-ghcjs-8.4.0.1.drv' failed
```

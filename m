From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencl-headers: use meta.{pkg,cmake}ConfigModules and add test
Date: Wed, 23 Dec 2026 15:26:20 +0000
Message-ID: <606507.c7998204814@nixpkgs.nixlore.dev>
In-Reply-To: <606507@nixpkgs.nixlore.dev>
References: <606507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606507#issuecomment-7998204814
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223152620.JP_WMaiFOcwUuHkis5-DJf_bf4PonB7x85YWnXKcwD8@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606507`
Commit: `f30453379c50de4cf25a8b6edab122885040e83d`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- haskellPackages.sdl2-mixer
- haskellPackages.grid-proto
- haskellPackages.spade
- haskellPackages.vulkan-init-sdl2

  ✅ 9 packages built:

- haskellPackages.aoc
- haskellPackages.sdl-try-drivers
- haskellPackages.sdl2
- haskellPackages.sdl2-cairo
- haskellPackages.LambdaHack
- haskellPackages.Allure
- haskellPackages.sdl2-ttf
- haskellPackages.sdl2-gfx
- haskellPackages.dear-imgui

---

haskellPackages.sdl2-mixer
<pre>/nix/store/a5vvxz9z91ldhvb3094b5z8yr6kyag05-ghc-9.12.4.20261102/bin/hsc2hs-ghc-9.12.4.20261102
Using hscolour version 1.25 found on system at:
/nix/store/ifcrpdlpplw8imx2430491rj9lqqhh35-hscolour-1.25/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/2kc8y3acq22x2s36q52haxkagvvkj8ag-gcc-wrapper-16.2.0/bin/ld
Using pkg-config version 0.29.2 found on system at:
/nix/store/2cskybzxw58p32k4cynb9qn7ys2b5jw6-pkg-config-wrapper-0.29.2/bin/pkg-config
Using runghc version 9.12.4.20261102 found on system at:
/nix/store/a5vvxz9z91ldhvb3094b5z8yr6kyag05-ghc-9.12.4.20261102/bin/runghc-9.12.4.20261102
Using strip version 2.46 found on system at:
/nix/store/2kc8y3acq22x2s36q52haxkagvvkj8ag-gcc-wrapper-16.2.0/bin/strip
Using tar found on system at:
/nix/store/bwfdibxkr2rih365jnzdy1r425jjc0s7-gnutar-1.35/bin/tar
No uhc found
Error: [Cabal-4345]
Missing dependencies on foreign libraries:
* Missing (or bad) C libraries: SDL2_mixer, SDL2_mixer, SDL2, SDL2_mixer, SDL2_mixer, SDL2, SDL2_mixer, SDL2_mixer, SDL2, SDL2_mixer, SDL2_mixer, SDL2, SDL2_mixer, SDL2_mixer, SDL2, SDL2_mixer, SDL2_mixer, SDL2
This problem can usually be solved by installing the system packages that provide these libraries (you may need the &quot;-dev&quot; versions). If the libraries are already installed but in a non-standard location then you can use the flags --extra-include-dirs= and --extra-lib-dirs= to specify where they are.If the library files do exist, it may contain errors that are caught by the C compiler at the preprocessing stage. In this case you can re-run &#x27;Setup configure&#x27; with the verbosity flag -v3 to see the error messages.
</pre>

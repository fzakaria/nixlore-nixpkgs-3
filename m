From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] Enable editor integration with F# 4.1
Date: Sun, 30 Apr 2017 15:45:01 +0000
Message-ID: <25354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25354
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

init: dotnetPackages.FSharpAutoComplete_0_32_0 at 0.32.0
init: dotnetPackages.FSharpCompilerCodeDom_1 at 1.0.0.1
init: dotnetPackages.FSharpCompilerService_11_0_9 at 11.0.9
init: dotnetPackages.FSharpCompilerServiceProjectCracker_11_0_9 at 11.0.9
init: dotnetPackages.FSharpData_2_3_3 at 2.3.3
init: dotnetPackages.FSharpFormatting_2_14_4 at 2.14.4
init: dotnetPackages.DotnetProjInfo at 0.6.0
init: dotnetPackages.FParsec at 1.0.2
init: dotnetPackages.FSharpLintCore at 0.7.4-beta
init: dotnetPackages.SystemReflectionMetadata at 1.4.2
init: dotnetPackages.Suave_1_1_3 at 1.1.3

###### Motivation for this change


###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25354
base-commit: 5628cebcf0bd8f36c7d87b2cfa7b6b07768abc08

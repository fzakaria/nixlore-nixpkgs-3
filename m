From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] httplz: 1.5.0 -> 1.5.1
Date: Fri, 16 Aug 2019 17:01:51 +0000
Message-ID: <66726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66726
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It's a minor update, it only updates the hyper-native-tls Rust dependency.
https://github.com/thecoshman/http/releases/tag/v1.5.1

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

nix path-info -Sh ./result
/nix/store/gfgd5kwpb6gxb1a61dlma71dyyqkhj73-httplz-1.5.0	  35.5M

nix path-info -Sh ./result
/nix/store/d3c2xzwynkwf8jlidp53psymqi5fx7bz-httplz-1.5.1	  35.5M

###### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66726
base-commit: f426173e30d2f7dcc151b3d67a29ee6e8ca39c1a

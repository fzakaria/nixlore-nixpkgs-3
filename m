From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] httplz: 1.5.1 -> 1.5.2
Date: Tue, 20 Aug 2019 01:40:08 +0000
Message-ID: <67005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67005
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
new release. Fix some "Port [detection] handling on OSX".

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

nix path-info -S /nix/store/zdxpg204x7y2qkmdh79q73gqws2kqxj7-httplz-1.5.1
/nix/store/zdxpg204x7y2qkmdh79q73gqws2kqxj7-httplz-1.5.1	   37270120

nix path-info -S /nix/store/b8pwwx2382jikcx2snx1dpfh9q8ar1f2-httplz-1.5.2
/nix/store/b8pwwx2382jikcx2snx1dpfh9q8ar1f2-httplz-1.5.2	   37127144

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67005
base-commit: 3a0d0b9a0b55593c03489b950bff848971f613dc

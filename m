From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulumi: 1.4.0 -> 1.7.1
Date: Sat, 21 Dec 2019 04:21:04 +0000
Message-ID: <76123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76123
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
  - **only the pulumi command is working** I think it was like this on the previous version.
  - [X] pulumi
  - [ ] pulumi-analyzer-policy
  - [ ] pulumi-language-dotnet
  - [ ] pulumi-language-go
  - [ ] pulumi-language-nodejs
  - [ ] pulumi-language-python
  - [ ] pulumi-resource-aws
  - [ ] pulumi-resource-gcp
  - [ ] pulumi-resource-kubernetes
  - [ ] pulumi-resource-pulumi-nodejs
  - [ ] pulumi-resource-pulumi-python
  - [ ] pulumi-resource-random
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @peterromfeldhk @jlesquembre

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76123
base-commit: 24660a14a29bbdcf71fc4ab6f6d33f3f66c4e383

From: "mwu" <mwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ssm-agent: 2.0.633.0 -> 2.3.760.0
Date: Wed, 27 Nov 2019 22:46:23 +0000
Message-ID: <74384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74384
X-GitHub-Login: mwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping version and switching to Amazon's executable names

###### Motivation for this change

To bring the ssm-agent up to date and support new features like AWS Session Manager and SSM SSH.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [x] Tested `aws ssm start-session` works, as does using it as an ssh ProxyCommand. Also tested ssm runShellScript via the AWS console.

###### Notify maintainers

cc @copumpkin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74384
base-commit: 0ee0489d42e6f0df5991113caee6feae97bca057

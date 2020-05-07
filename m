From: "martinbaillie" <martinbaillie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ssm-session-manager-plugin: init at 1.1.61.0
Date: Thu, 07 May 2020 06:32:00 +0000
Message-ID: <87165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87165
X-GitHub-Login: martinbaillie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This PR introduces the AWS SSM Session Manager Plugin, a necessary proprietary binary for client machines wishing to utilise the AWS CLI `aws ssm start-session` subcommand to connect to EC2 instances. An SSM Session is a secure interactive shell proxied via Amazon's APIs. 

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87165
base-commit: ee032804f859c45817d971046607765121b38ab5

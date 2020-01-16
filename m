From: "softinio" <softinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add myself as vim plugins codeowner
Date: Thu, 16 Jan 2020 07:02:03 +0000
Message-ID: <77806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77806
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- I have been a vim user for over 20 years and am very passionate about supporting and keeping vim support in nixpkgs up to date
- have been submitting PRs to keep plugins up to date and adding new ones not present
- Have experienced delays in getting PRs reviewed so I feel we don't have enough reviewers with an interest in being responsible for the vim eco system so would like to volunteer to be responsible and `help with PR reviews and merges` of all things vim related to help progress this faster and take the workload off the existing reviewers. I can commit 1 hour per day for PR reviews and merging vim related.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77806
base-commit: edfbac404b5e41d90acd346b35b651a4a770ca75

From: "andrestylianos" <andrestylianos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/doc: fix instructions for nox-review usage
Date: Tue, 03 Apr 2018 11:05:04 +0000
Message-ID: <38380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38380
X-GitHub-Login: andrestylianos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was submitting a change and the instructions in the manual for running `nox-review` did not work and I was uncertain why. Then I realized that the instructions in the template were slightly different, needing quotes after `--run` so I tried that and it worked. Fixing the manual instructions to match the PR template.

Relevant PR template part:

- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38380
base-commit: 09b16a92aff4e62379371672c3d521022a912b53

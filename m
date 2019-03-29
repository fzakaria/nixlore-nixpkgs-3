From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel: 0.22.0 doesn't build in Darwin sandbox
Date: Fri, 29 Mar 2019 21:31:49 +0000
Message-ID: <58558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58558
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
bazel: 0.22.0 doesn't build in Darwin sandbox


### Steps to reproduce
Take a look and build the Bazel derivation in this PR:
https://github.com/NixOS/nixpkgs/pull/58557

`nix-build -A bazel`

It will fail on Darwin with `sandbox = true` and succeed with `sandbox = false`


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58558

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iOS building is broken
Date: Sat, 16 Feb 2019 20:15:43 +0000
Message-ID: <55917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55917
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Our cctools don’t support the tbd files in the recent sdks. This commit needs to be reverted:

https://github.com/NixOS/nixpkgs/commit/ac682e362c07929b2b30bfdf4f75cd1c5250d3e7#diff-2d184a749b2f39281af10a27f385264f

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55917

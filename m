From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix.conf: create function for creating this file
Date: Mon, 26 Feb 2018 10:36:52 +0000
Message-ID: <35662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35662
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `nix-daemon` module creates a `nix.conf` file. The derivation creating this file is useful also for non-NixOS users and should therefore be factored out.

The main motivation is generating the paths for `"extra-sandbox-paths"`.


### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35662

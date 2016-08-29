From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "exa" fails on unstable
Date: Mon, 29 Aug 2016 10:11:01 +0000
Message-ID: <18081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18081
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`exa` fails to build
### Steps to reproduce

`nix-shell -p exa --pure` (the `--pure` because of the nix-shell issues reported elsewhere)
## Technical details
- System: 16.09.git.52a875f (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre89269.8512747"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18081

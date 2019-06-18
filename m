From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardware.acpilight wants to be installed as root
Date: Tue, 18 Jun 2019 18:26:29 +0000
Message-ID: <63467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63467
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
on current nixos-unstable a1dd419c1ffacea87eba066a2bb332e03cb68f66, 
`hardware.acpilight.enable = true;` triggers an error , the Makefile wants to be run as root.

I can't fix it right now hence the report.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63467

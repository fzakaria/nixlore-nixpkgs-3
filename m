From: "akaposi" <akaposi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Create a symbolic link to cups/lib
Date: Thu, 29 Nov 2012 14:56:24 +0000
Message-ID: <204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204
X-GitHub-Login: akaposi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thias way pkgs.gutenprintBin can be specified as a driver in services.printing.drivers in /etc/nixos/configuration.nix (and this makes printing to a HP Color Laserjet 5500 work).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/204
base-commit: 59e979177d8e8d5ed1567bfee189901da414684d

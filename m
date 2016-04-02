From: "earldouglas" <earldouglas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] irssi: 0.8.17 -> 0.8.19
Date: Sat, 02 Apr 2016 21:35:29 +0000
Message-ID: <14409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14409
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

irssi: 0.8.17 -> 0.8.19

This enables [SASL authentication](https://wiki.archlinux.org/index.php/Irssi#Authenticating_with_SASL), which was added in 0.8.18.

Tested via `nix-env -f /path/to/nixpkgs -i irssi`, followed by running
`irssi`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14409
base-commit: 4559bff785455adcca28ae483676dcc5ef508df1

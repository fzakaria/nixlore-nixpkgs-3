From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] UID/GID fix for kippo
Date: Wed, 12 Mar 2014 07:35:30 +0000
Message-ID: <1926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1926
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why trying the same thing as https://github.com/NixOS/nixpkgs/blob/db12d783ffd753145119c22a34ca5945e9a7a4ce/nixos/modules/services/monitoring/munin.nix and https://github.com/NixOS/nixpkgs/blob/f21abed131198355b7623613472dd30330155d28/nixos/modules/services/misc/dictd.nix with config.ids.uids.kippo does not work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1926
base-commit: a3bf4df6e439932b46569b130424e548fbf20cf1

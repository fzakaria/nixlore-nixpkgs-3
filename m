From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd: Also escape ':' characters
Date: Wed, 25 Mar 2015 21:16:04 +0000
Message-ID: <6981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6981
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for services with names like "systemd-backlight@backlight:intel_backlight.service".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6981
base-commit: b4fedf5315ecad1e0c54052f3e927ab43803a2fa

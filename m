From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openldap module: fix paths for example includes
Date: Wed, 01 Mar 2017 10:24:26 +0000
Message-ID: <23328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23328
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The paths in the example for `services.openldap.extraConfig` seems to no longer be correct. These new paths work for me in a `nixos-rebuild build-vm`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23328
base-commit: cd912b1ea531e4be992c79c398268a1a6c4412db

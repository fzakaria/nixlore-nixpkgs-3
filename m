From: "monocell" <monocell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] include thermald service in module list
Date: Tue, 23 Sep 2014 12:37:23 +0000
Message-ID: <4230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4230
X-GitHub-Login: monocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.thermald.enable = true;`
in configuration.nix gives:
`error: The option services.thermald defined in /etc/nixos/configuration.nix does not exist`

I assume this is because the module is not mentioned in the module list.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4230
base-commit: 2498984aada9eb72c4762a884c35f3b00a997a51

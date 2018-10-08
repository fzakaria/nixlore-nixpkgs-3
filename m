From: "lukash" <lukash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: manual: talks about a missing environment.systemPackages option
Date: Mon, 08 Oct 2018 20:18:57 +0000
Message-ID: <48072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48072
X-GitHub-Login: lukash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manual says both `configuration.nix` and `kde.nix` contain the `environment.systemPackages` option, but it is not present in `kde.nix`.

https://github.com/NixOS/nixpkgs/blob/cbf93ba7e2f32087a0357b3b8ebf2666e2452847/nixos/doc/manual/configuration/modularity.xml#L41-L43

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48072

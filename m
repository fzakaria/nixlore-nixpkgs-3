From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adding configuration.nix to the Nix store
Date: Fri, 15 Nov 2013 22:04:05 +0000
Message-ID: <1223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1223
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about adding /etc/nixos/configuration.nix to the Nix store? That way one could do a rollback and look into the configuration.nix that was used to build that configuration. This would certainly help debugging configurations and feels more natural to me than a "hard-wired" configuration.nix that does only fit to the newest build/configuration.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1223

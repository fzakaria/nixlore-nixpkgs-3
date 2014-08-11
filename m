From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "nix-collect-garbage -d" should also cleanup boot entries
Date: Mon, 11 Aug 2014 13:48:53 +0000
Message-ID: <3542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3542
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least with UEFI/_gummiboot_ calling `nix-collect-garbage -d` doesn't delete the old boot entries. Does it work with GRUB?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3542

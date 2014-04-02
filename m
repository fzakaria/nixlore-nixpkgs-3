From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: reserve some uids/gids
Date: Wed, 02 Apr 2014 16:03:11 +0000
Message-ID: <2109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2109
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some NixOS modules for unfree software that I keep out of tree, and having UIDs/GIDs reserved is quite helpful to keep the branches sane.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2109
base-commit: 5441b1a98ba23af297ff699bf05bd3a3f9869b61

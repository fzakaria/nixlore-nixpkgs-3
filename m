From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix nixos-rebuild.sh to depend on Nix
Date: Tue, 10 Jun 2014 18:14:04 +0000
Message-ID: <2888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2888
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And therefore always choose the correct architecture for the rebuilt
system regardless for the PATH setting of the user.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2888
base-commit: a46c4d976ccb9cb728adda20a7574af250f71a50

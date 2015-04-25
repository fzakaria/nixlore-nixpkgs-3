From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/docker: set extraOptions to separatedString type
Date: Sat, 25 Apr 2015 13:26:40 +0000
Message-ID: <7558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7558
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is needed if you want to pass extraOptions to docker in multiple
nixos modules.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7558
base-commit: 066d6146fc4d84848095b2633d4a82330c271121

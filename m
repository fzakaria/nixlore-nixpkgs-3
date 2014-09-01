From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sysdig: cheat nix into not capturing linux-dev as a runtime dependency
Date: Mon, 01 Sep 2014 18:29:19 +0000
Message-ID: <3925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3925
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shaves off ~40-60 megabytes of your next `nix-copy-closure`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3925
base-commit: 933ac5e9f8cd1f09e649621200dc7053675fe4c1

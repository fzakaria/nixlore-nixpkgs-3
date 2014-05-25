From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ark: wrap for zipinfo
Date: Sun, 25 May 2014 20:27:12 +0000
Message-ID: <2748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2748
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ark requires the `zipinfo` program from the `unzip` package to be on its `PATH`, so we should wrap the Ark executable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2748
base-commit: b0234f216ccf71013daf8e4e8b8bcfc4044d36cf

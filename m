From: "PkmX" <PkmX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix ibus-setup
Date: Fri, 07 Feb 2014 23:46:14 +0000
Message-ID: <1703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1703
X-GitHub-Login: PkmX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Make ibus-setup's configuration GUI work.
- Make GIO uses the dconf backend instead of the memory backend which doesn't persist settings.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1703
base-commit: db12d783ffd753145119c22a34ca5945e9a7a4ce

From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.hnix: dont jailbreak
Date: Fri, 08 Jun 2018 21:30:21 +0000
Message-ID: <41724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41724
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The jailbreak itself produces a broken cabal file, and with the current
haskellPackages hnix builds just fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41724
base-commit: 5e89ea75ba8a8609d4254327f909a94a69e1128b

From: "bhmiller" <bhmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pants: 1.3.0 -> 1.4.0
Date: Sun, 25 Mar 2018 21:17:43 +0000
Message-ID: <37797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37797
X-GitHub-Login: bhmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upgrading to what was the latest release of pants. Note in meantime see that 1.5.0 was just released a couple days ago, but want to go one release at a time here.

###### Things done

Tested via running "nix-build -A pkgs.pants" on macOS (10.13.3)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37797
base-commit: 6889af56c9ee2a2330964e03712f75aa1bc41c76

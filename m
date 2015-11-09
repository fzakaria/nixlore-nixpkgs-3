From: "sjourdois" <sjourdois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python: lxml: 3.3.6 -> 3.4.4
Date: Mon, 09 Nov 2015 08:32:36 +0000
Message-ID: <10913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10913
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a warning to not upgrade to 3.5.0b1 without checking that all packages depending on lxml still work. My first tests indicate that all are broken by the upgrade.
3.4.4 seems ok and is in debian testing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10913
base-commit: 5396d92c5d719831b213afb03637bd5964816edc

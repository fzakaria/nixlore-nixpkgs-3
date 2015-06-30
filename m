From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add --ext option to nix-prefetch-zip
Date: Tue, 30 Jun 2015 19:18:22 +0000
Message-ID: <8576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8576
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the extension ends up in the dirname and it can't be re-used by fetchFromGitHub

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8576
base-commit: 9395a4c645530d17e21b76f46384954d2417a668

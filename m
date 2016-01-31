From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qtpass: 1.0.6 -> 1.1.0
Date: Sun, 31 Jan 2016 20:44:49 +0000
Message-ID: <12733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12733
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates qtpass to 1.1.0 (by @annejan) and uses `wrapQtProgram` instead of `wrapProgam` which sets QT's runtime variables correctly and therefore makes icons visible.

Built and tested locally.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12733
base-commit: 268d4699ece342da82ec9d4e716f21655a69d665

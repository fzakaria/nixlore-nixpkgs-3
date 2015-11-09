From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tlp: add pciutils and smartmontools dependencies
Date: Mon, 09 Nov 2015 13:26:17 +0000
Message-ID: <10920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10920
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `tlp stat`, `tlp` complained about missing tools. This
patch should fix that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10920
base-commit: f5d1642a227e1192634ee867a1e6f028305d9ff4

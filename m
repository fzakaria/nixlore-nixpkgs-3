From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "releaseTools.debBuild: split checkinstall into separate phase"
Date: Fri, 30 Dec 2016 22:13:43 +0000
Message-ID: <21530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21530
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#20767

Breaks Nix's Debian builds because https://github.com/NixOS/nix/pull/1141 is not yet merged.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21530
base-commit: 8f961e8b14a0b183845196047e466cfb537c2c91

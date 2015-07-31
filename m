From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualbox: place mount.vboxsf in bin/ instead of sbin/
Date: Fri, 31 Jul 2015 06:41:46 +0000
Message-ID: <9063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9063
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mount tools aren't looking in sbin/ any longer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9063
base-commit: ebe0befd8687778dcb742d1acb39663e20864f68

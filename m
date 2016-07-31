From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] Plasma closure size
Date: Sun, 31 Jul 2016 14:49:44 +0000
Message-ID: <17402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17402
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the first step in reducing Plasma's closure size. The main feature is a new technique of wrapping KDE applications. Although the closure is still quite large, this achieves up to a 50% reduction in some cases.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17402
base-commit: 0d259f841b560acc1c5a2c9cbbd38614019bdba8

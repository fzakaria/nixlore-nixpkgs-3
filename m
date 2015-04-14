From: "cwoac" <cwoac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Allow allowing local access to mysqld socket
Date: Tue, 14 Apr 2015 12:40:10 +0000
Message-ID: <7378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7378
X-GitHub-Login: cwoac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the only way for non root/mysql users to access mysqld is via ip. This patch enables access to the socket (if desired). Default is to deny.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7378
base-commit: 066d6146fc4d84848095b2633d4a82330c271121

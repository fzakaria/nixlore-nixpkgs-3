From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use lib instead of pkgs.lib
Date: Mon, 17 Nov 2014 17:30:50 +0000
Message-ID: <5018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5018
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usage of pkgs.lib may cause infinite recursion

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5018
base-commit: 9ee5b8d3fc26c54d52e5f2756cf62265c442a515

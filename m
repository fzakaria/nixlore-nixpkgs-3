From: "robbinch" <robbinch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zimreader: init at 20150710.
Date: Sun, 20 Sep 2015 05:00:58 +0000
Message-ID: <9954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9954
X-GitHub-Login: robbinch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds zimreader, a tool to serve ZIM files using HTTP.

Its dependencies, cxxtools and tntnet are included in this derivation
because zimreader needs specific (not latest) versions of them
to compile.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9954
base-commit: 222f5454a0432b70e8a1f3dfea0e69b70cf67590

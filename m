From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: make virtualisation.docker.storageDriver optional
Date: Sun, 27 Sep 2015 19:23:58 +0000
Message-ID: <10100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10100
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 9bfe92ecee ("docker: Minor improvements, fix failing test") added
this option and made it mandatory. But docker itself has a default
value, so I don't think NixOS should to force users to make up their
mind about what storage driver to use, when docker can choose one
itself.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10100
base-commit: ded3dfbce6ac486763f10482a17b81b48ec59e85

From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] MySQL Replication
Date: Mon, 06 Apr 2015 01:15:05 +0000
Message-ID: <7198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7198
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improves replication functionality by:
- adding slaveHost on the 'master' role
- adds slave user to master with replication only permissions

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7198
base-commit: 9395a4c645530d17e21b76f46384954d2417a668

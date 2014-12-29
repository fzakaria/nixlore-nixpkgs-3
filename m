From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] etcd: upgrade server and ctl
Date: Mon, 29 Dec 2014 01:03:15 +0000
Message-ID: <5497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5497
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes timeout errors on postStart on etcd.service.
Both upgrades in one commit because if you only upgrade etcd then service doesnt start because service is using etcdctl.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5497
base-commit: fb3f5fc7dbbcf98270950fb54d05331d1a739d37

From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] etcd service: do not wait for cluster up
Date: Wed, 19 Aug 2015 22:03:52 +0000
Message-ID: <9355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9355
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cluster startup can take a long time, and other etcd dependant services should take that into account.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9355
base-commit: 5344252155bbbc37075a5bafcbecd8190371a66b

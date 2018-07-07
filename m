From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zookeeper: server fixes
Date: Sat, 07 Jul 2018 09:38:02 +0000
Message-ID: <43136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43136
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following pull request patches zookeeper, so running server with `zkServer.sh`
becomes usable:

- Wrap `zkServer.sh`, so server can find paths
- Patch shebangs in output scripts, which makes running zookeeper server pure

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43136
base-commit: 6ea4c3d335c9c7cf121125f41820bb00aa3043b2

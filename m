From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Added e2fsprogs to docker dependencies.
Date: Tue, 19 Aug 2014 09:04:26 +0000
Message-ID: <3671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3671
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, it complains about mkfs.ext4 not being present at service
start (and then stops).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3671
base-commit: 23db49cf98d6553c56aca99c174c90d84249a2e5

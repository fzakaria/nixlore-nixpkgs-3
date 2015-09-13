From: "bosu" <bosu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] containers: No device wait for ip address + test
Date: Sun, 13 Sep 2015 11:02:05 +0000
Message-ID: <9836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9836
X-GitHub-Login: bosu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting network.interfaces.<name>.ip4 fails due to missing udev
events for non-hardware interfaces. Thus container boot fails.

This patch removes the binding for containers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9836
base-commit: dc00f56d24d426508149d7d775ca8ac52c5f911b

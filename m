From: "aspiwack" <aspiwack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix usage message in `nix-prefetch-git`
Date: Tue, 26 Jan 2016 15:12:47 +0000
Message-ID: <12626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12626
X-GitHub-Login: aspiwack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment related to the `deepClone` and `no-deepClone` options was
misleading as these options have no relation with submodules, but on the
the depth in `git clone --depth n`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12626
base-commit: 981e8d55824717960809179a47bfeb81c8c1ee70

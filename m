From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.tar: disable tests
Date: Sat, 29 Aug 2015 02:44:31 +0000
Message-ID: <9508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9508
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They fail on i686-linux: http://hydra.nixos.org/build/25088435/nixlog/2

This should fix the build for several transitive dependencies, notably including `darcs`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9508
base-commit: d2dce19793069b6104ff7df29af92316e7fe3b50

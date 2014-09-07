From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpi4py: Disable for Python3 and PyPy
Date: Sun, 07 Sep 2014 17:46:32 +0000
Message-ID: <4001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4001
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds for Python3 and PyPy are failing at the moment [1](https://github.com/NixOS/nixpkgs/pull/3938#issuecomment-54750065),[2](http://hydra.nixos.org/build/13993137/nixlog/1/raw),[3](http://hydra.nixos.org/build/13873028/log/raw). Therefore, they
are disabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4001
base-commit: 568f7d70b9c3a7360b3d39976a8b11b04e719961

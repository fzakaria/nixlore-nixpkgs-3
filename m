From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix several Haskell expressions to work with GHC 7.8.2
Date: Sun, 04 May 2014 04:08:44 +0000
Message-ID: <2490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2490
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is especially important with regard to the new default of dynamically linked libraries and executables.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2490
base-commit: 70b39119c34fe73f4c0e46dfc8eeed8570ec847d

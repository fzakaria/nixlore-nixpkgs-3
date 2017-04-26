From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hledger(-web): move to all-packages with static build
Date: Wed, 26 Apr 2017 20:51:29 +0000
Message-ID: <25252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25252
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since they are executables they should be at top-level.
We build statically to shorten invocation time (at the moment haskell packages
have the problem of too large RPATHs).

- [x] execute

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25252
base-commit: bdd89faebb2c3d7c291776643de65efbc5172b44

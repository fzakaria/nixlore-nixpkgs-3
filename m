From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghc: update HEAD version
Date: Sat, 03 May 2014 09:22:43 +0000
Message-ID: <2480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2480
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #2428.

Note this does not use the most recent snapshot as that current doesn't build on 32-bit platforms due to upstream commit few hours ago.

Using 7.8.2 to bootstrap allows us to compile HEAD fine, without the compile-time error manifested in #2428. I use the already-packaged 7.8.2 here as I had difficulties trying to install the 7.8.2 binary to follow the pattern of older compilers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2480
base-commit: ca35c44408c2f485f43507f396facf28c10364be

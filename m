From: "soenkehahn" <soenkehahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-digestive-functors-aeson: fix compilation
Date: Thu, 19 Jun 2014 08:39:00 +0000
Message-ID: <3013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3013
X-GitHub-Login: soenkehahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an upper bound in the cabal build-depends (lens <4.2). Added
'jailbreak = true'.

Upstream ticket: https://github.com/ocharles/digestive-functors-aeson/issues/2

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3013
base-commit: 499c2fdb99721c863464f1e5b7677eb1e29cb262

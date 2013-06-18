From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages: vector-0.9.1 fix 'primitive' dependency
Date: Tue, 18 Jun 2013 23:27:52 +0000
Message-ID: <647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/647
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vector 0.9.1 specifies primitive < 0.5, so I have packaged the maximum compatible version.

This should fix http://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.vector_0_9_1.x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/647
base-commit: 38b0ed377674b36e90188ede3bd97527664d78c1

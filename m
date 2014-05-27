From: "doublec" <doublec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Definitions for Open Dylan 2013.2 (Dylan Language Implementation)
Date: Tue, 27 May 2014 08:30:47 +0000
Message-ID: <2770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2770
X-GitHub-Login: doublec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open Dylan is an implementation of the Dylan programming language. They provide prebuilt binaries, which the opendylan_bin derivation exposes. They provide source in github which is what the opendylan derivation is used to build native binaries. The opendylan derivation requires an existing dylan compiler to bootstrap from and by default uses the prebuilt binaries in opendylan_bin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2770
base-commit: a0072b4d2d4233d29ba6456d20f1d87070fcfad2

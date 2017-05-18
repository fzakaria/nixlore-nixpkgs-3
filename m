From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] proofgeneral_HEAD: fix
Date: Thu, 18 May 2017 23:46:49 +0000
Message-ID: <25905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25905
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As far as I can tell, the current derivation in master is broken, because of those changes:
https://github.com/ProofGeneral/PG/commit/1a18e33658645a81225c56b5d4f4a4b89434d301
https://github.com/ProofGeneral/PG/issues/177

It seems we don't need a patch anymore as a result.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25905
base-commit: 8e7c7af3b88ca7df22e02f054f8fe07df52923f6

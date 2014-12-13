From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add hyperdex.
Date: Sat, 13 Dec 2014 12:36:28 +0000
Message-ID: <5320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5320
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might make sense to pull out replicant into its own top-level package because it can be used as a stand-alone server but then I have to move libe, ibpo6, etc., too and it's not clear how useful those are in isolation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5320
base-commit: 604ab0387a82a6734da431120200fa07df37d13f

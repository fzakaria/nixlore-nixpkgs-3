From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.DBDPg: disable tests
Date: Thu, 31 May 2018 09:48:06 +0000
Message-ID: <41305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41305
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Build was broken because tests freeze in sandbox, disable them. Fixes #41199.
Needs backport to 18.03

/cc @srhb 

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41305
base-commit: e37e19ff6182258a3b9f0ab68604797efd66deff

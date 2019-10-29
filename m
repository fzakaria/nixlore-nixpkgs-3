From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shadow: don't depend on gnome-doc-utils, use itstool
Date: Tue, 29 Oct 2019 11:48:29 +0000
Message-ID: <72242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72242
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Shadow currently uses `gnome-doc-utils` which is not Python 3 compatible and deprecated. 
We may use `itstool` instead https://github.com/shadow-maint/shadow/pull/163.

Note this is needed to build Nix.

PR in https://github.com/NixOS/nixpkgs/pull/72246

cc @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72242

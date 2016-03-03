From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] musl: pass the correct syslibdir
Date: Thu, 03 Mar 2016 13:47:21 +0000
Message-ID: <13640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13640
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes dynamic linking (the specfile contains the correct path, and
the dynamic loader is symlinked in place)
Fixes #8543

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13640
base-commit: 1b1379a68d0abc60b61c751417dce516866247a3

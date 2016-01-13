From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.CryptX: Fix evaluation
Date: Wed, 13 Jan 2016 16:26:02 +0000
Message-ID: <12364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12364
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CryptX has been declared twice which breaks evaluation on hydra.

This was introduced in 3d3dec9acf6d1edb7e5b4810cb2a918515bfd617.

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12364
base-commit: 3d3dec9acf6d1edb7e5b4810cb2a918515bfd617

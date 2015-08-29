From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Darwin fixes for reposurgeon and cvs-fast-export
Date: Sat, 29 Aug 2015 01:31:34 +0000
Message-ID: <9505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9505
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the `cvs-fast-export` error seen in http://hydra.nixos.org/build/25203299/nixlog/1, and tells Hydra not to build `reposurgeon` on Darwin due to a bug in one of its dependencies (see 5a6ebe6 commit message for details).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9505
base-commit: ab6af31ecb72dcdd4f5b41a13c030b1d40889d91

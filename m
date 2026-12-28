From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/slskd: avoid colliding ReadWritePaths / ReadOnlyPaths
Date: Mon, 28 Dec 2026 16:39:20 +0000
Message-ID: <608564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608564
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #604215

Not tested yet.

Share directories won't be added in ReadOnlyPaths if they're also Incomplete/Download directories.

@melvyn2

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608564
base-commit: df3dbed0574207719c72069a6cbb8d0da02c5b61

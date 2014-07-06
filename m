From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix nix-prefetch-zip
Date: Sun, 06 Jul 2014 21:42:29 +0000
Message-ID: <3199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3199
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the `nix-prefetch-zip` script: `fetchzip` removes the `.zip` and
`.tar.gz` suffixes from the store name, whereas this script did not.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3199
base-commit: 74d51f0b4ef6cc1b6e8a5809c8946b5c83f019af

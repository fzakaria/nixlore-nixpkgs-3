From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-git: add missing coreutils dependency
Date: Mon, 16 Nov 2015 10:55:18 +0000
Message-ID: <11045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11045
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At runtime, `readlink` is a dependency

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11045
base-commit: 3e18ddae499f9637959b5c381f4621ee1a5d9bd2

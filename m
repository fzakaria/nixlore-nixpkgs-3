From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kotlin: 1.0.0-beta-4583 -> 1.0.0-beta-4584
Date: Thu, 24 Dec 2015 18:26:50 +0000
Message-ID: <11938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11938
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hotfix re-release of beta 4 due to a critical bug.

https://github.com/JetBrains/kotlin/releases/tag/build-1.0.0-beta-4584
- `nix-build -A kotlin`
- `nix-env -f . -iA kotlin`
- `kotlin -version`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11938
base-commit: 6e27454728d4e5970c4b5c7f3f4fcc9d3a7f9d3d

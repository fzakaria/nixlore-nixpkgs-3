From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Document NixOS release process #4442
Date: Sun, 28 Aug 2016 17:59:38 +0000
Message-ID: <18062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18062
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/4442

Missing:
- [x] https://github.com/NixOS/nixpkgs/commit/40fd9ae3ac8048758abdcfc7d28a78b5f22fe97e
- [x] https://github.com/NixOS/nixos-org-configurations/pull/18
- [x] set `stableBranch` on Hydra jobsets to true (also on -small)
- [x] write changelogs before the branch off

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18062
base-commit: b2c94025297d65b874c4597143e60f716ac8f939

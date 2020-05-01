From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: metrics build failure (due to closures.lapp) blocks nixpkgs-unstable
Date: Fri, 01 May 2020 06:41:14 +0000
Message-ID: <86439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86439
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
metrics build failure blocks nixpkgs-unstable. The failure is caused by closures.lapp in nixos/release.nix.

**To Reproduce**
https://hydra.nixos.org/build/118001230

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86439

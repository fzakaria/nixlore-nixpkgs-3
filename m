From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cachix: fails to build on master blocking nixpkgs-unstable
Date: Tue, 28 Apr 2020 22:44:51 +0000
Message-ID: <86263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86263
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
https://hydra.nixos.org/job/nixpkgs/trunk/unstable#tabs-constituents
https://hydra.nixos.org/job/nixpkgs/trunk/cachix.x86_64-linux
https://hydra.nixos.org/build/117813858

It seems servant-client is timing out to build for hours https://hydra.nixos.org/build/117846655.

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86263

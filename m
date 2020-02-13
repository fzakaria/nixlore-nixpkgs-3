From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.os-prober is broken
Date: Thu, 13 Feb 2020 18:39:54 +0000
Message-ID: <80041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80041
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
See https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.os-prober.x86_64-linux

This is because vmTools.diskImageFuns.debian9i386 doesn't build #77396

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80041

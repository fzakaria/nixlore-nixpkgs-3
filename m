From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/stage1: add copytoram support
Date: Tue, 18 Apr 2017 13:31:47 +0000
Message-ID: <24996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24996
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change adds the possibility for the copytoram kernel parameter. If supplied the whole image is loaded into a tmpfs during stage-1. Afterwards a removal of the USB-device/CD is possible without the system breaking.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24996
base-commit: 91ad6b35970b1378ac99de209b4ec48318704b07

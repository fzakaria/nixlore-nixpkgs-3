From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/stage1: add copytoram support
Date: Tue, 18 Apr 2017 18:50:20 +0000
Message-ID: <25005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25005
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change adds the possibility for the copytoram kernel parameter. If supplied the whole image is loaded into a tmpfs during stage-1. Afterwards a removal of the USB-device/CD is possible without the system breaking.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25005
base-commit: 5c25c33a05720f6bf947970f142b72e991e05366

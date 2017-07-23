From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't set eu keyboard layout
Date: Sun, 23 Jul 2017 21:58:50 +0000
Message-ID: <27597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27597
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The new keyboard layout check introduced to fix #25526 doesn't accept the `eu` layout.

### Steps to reproduce

Put `services.xserver.layout = "eu";` in configuration.nix and try to rebuild. This will work in 17.03 and fail with unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27597

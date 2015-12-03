From: "TimoMeijer" <TimoMeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] displayManager module: Add assertion to have at least one session
Date: Thu, 03 Dec 2015 09:36:57 +0000
Message-ID: <11425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11425
X-GitHub-Login: TimoMeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implementation for #11064

Adds an assertion to check if at least one desktopManager or windowManager is enabled.

@vcunat @nbp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11425
base-commit: eeb2935ac5a74eeb3d2e32f311fd6e6ef743e78c

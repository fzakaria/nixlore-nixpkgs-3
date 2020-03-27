From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "mypy: 0.761 -> 0.770"
Date: Fri, 27 Mar 2020 00:51:34 +0000
Message-ID: <83459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83459
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e7c3e277b621e281c44d5835a97215ec2d2f8739.

See https://github.com/NixOS/nixpkgs/issues/83458

This currently blocks the channel.

We'll put the update back once a proper fix is in place for the new regression.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83459
base-commit: 1854831909783ab4238115906d1d90474c862cb4

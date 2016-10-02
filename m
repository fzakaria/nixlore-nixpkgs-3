From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "mesa_drivers: work around #16779"
Date: Sun, 02 Oct 2016 21:54:45 +0000
Message-ID: <19177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19177
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7a003eb9d52bc0210308af473e706c065a21aa40.

This reversion is already present in 16.09.

This is a mass-rebuild, but the channel is currently broken because the succeeding builds produce broken binaries. Therefore, I think it should go directly into master.

This is a stop-gap measure to keep the channel building until a [comprehensive solution](https://github.com/NixOS/nixpkgs/commit/7a003eb9d52bc0210308af473e706c065a21aa40#commitcomment-19259773) is available.

Attn. @vcunat @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19177
base-commit: 1b255790b42e01791227d3b40b26bf690c09df6f

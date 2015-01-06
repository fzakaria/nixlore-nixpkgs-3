From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/rngd: some fixes
Date: Tue, 06 Jan 2015 14:31:49 +0000
Message-ID: <5604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5604
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small cleanup (`restartTriggers` is not needed there IIRC, it restarts without it at least), and fix of tpm's handling.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5604
base-commit: c876f7a25dd3437f27628cad3b1168909ab86461

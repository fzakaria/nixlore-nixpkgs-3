From: "sigma" <sigma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] adv_cmds: fix typo in file name
Date: Sun, 13 Dec 2015 20:06:38 +0000
Message-ID: <11689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11689
X-GitHub-Login: sigma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adv_cmds archive actually contains BSDmakefile, not BSDMakefile. While
that probably doesn't matter in default installations, it does matter
for case-sensitive filesystems.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11689
base-commit: 7bb418e02cf73fa6545e605ebab5a337b43e78a1

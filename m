From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfs regressions on stable kernels
Date: Sun, 08 Feb 2015 16:51:08 +0000
Message-ID: <6231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6231
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more of a heads up, as it's all out of my scope.

Stable kernel updates seem to break xfs. In nixos tests, one can see it e.g. on unstable http://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.installer.lvm.x86_64-linux, but the problem has been also backported to 14.04 and 14.12 branches.

I tried the job locally, getting:
- 3.14.30 OK, .31 and .32 fails;
- 3.12.36 OK, and .37 fails.

It seems the problem isn't just NixOS-specific https://forum.manjaro.org/index.php?topic=20211.0, but I've found practically no other mention.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6231

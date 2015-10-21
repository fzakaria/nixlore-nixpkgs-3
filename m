From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libgksu: fix paths to sudo
Date: Wed, 21 Oct 2015 22:32:58 +0000
Message-ID: <10524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10524
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gksudo didn't work because libgksu used wrong sudo file that doesn't have setuid bit.

cc: @romildo

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10524
base-commit: 95eb3a2256030878e7d40ebe45f4498f813deafe

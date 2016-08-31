From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot compile Linux 4.6 on stable channel. Backport needed
Date: Wed, 31 Aug 2016 12:16:43 +0000
Message-ID: <18157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18157
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Linux kernel 4.6 on the stable channel cannot be compiled due to an outdated patch.
The patch is removed from the master by the commit 1e806458dc4fbca4d2c67e93f0933d4193b5666b but it is not removed from the  stable channel. Please backport the commit.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18157

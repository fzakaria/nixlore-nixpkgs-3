From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/sudo: preserve $MODULE_DIR
Date: Thu, 25 Dec 2014 10:37:40 +0000
Message-ID: <5466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5466
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, "sudo modprobe foo" will try to work with modules in
/lib/modules instead of /run/current-system/kernel-modules/lib/modules.

---

I'd like to merge this into master and release-14.12. Any objections?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5466
base-commit: 600534513cdba6cd25fdfb5002688e49418e5a87

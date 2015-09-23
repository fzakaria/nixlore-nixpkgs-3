From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] open-iscsi: 2.0-871 -> 2.0-873
Date: Wed, 23 Sep 2015 10:09:09 +0000
Message-ID: <10016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10016
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove the kernel patch, since the package no longer builds the module, its already in the kernel
move it from the kernel function to the main all-packages list
unset broken, it is confirmed as working

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10016
base-commit: d9b4d81a39d70fc481e86bcfa3362d32a3578b44

From: "rick68" <rick68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix a fetchgit problem
Date: Sun, 27 Dec 2015 11:01:45 +0000
Message-ID: <11975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11975
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchgit` does not only remove `.git` directory, but also `.gitignore` file

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11975
base-commit: bd3ef3d1be2b815c2f1f56d0ce5514833a4ed412

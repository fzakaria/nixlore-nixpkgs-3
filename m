From: "bosu" <bosu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] containers: add interfaces config option.
Date: Sat, 22 Aug 2015 10:04:29 +0000
Message-ID: <9395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9395
X-GitHub-Login: bosu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses systemd-nspawn's --network-interface to move
existing interfaces into the container.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9395
base-commit: a1d85fc261027bcae8e403115d21cd31a2b4dbb5

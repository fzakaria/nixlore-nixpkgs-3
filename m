From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] add a wrapper to gdb which adds gcc (or other paths) as safe path
Date: Thu, 19 Nov 2015 04:23:23 +0000
Message-ID: <11139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11139
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes #10427. Though I'm not sure if defaulting to adding gcc is the right way to do it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11139
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0

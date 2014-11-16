From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Glibc with shell
Date: Sun, 16 Nov 2014 00:19:37 +0000
Message-ID: <4998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4998
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On linux, combine the final `glibc` with the final `bash`, and use the `sh` from `bash` for `glibc`'s `system(3)`, `popen(3)`, etc.

Fixes #1424

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4998
base-commit: 9395a4c645530d17e21b76f46384954d2417a668

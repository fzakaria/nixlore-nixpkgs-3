From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fish: fix hidden dependency on ul(1) on Linux
Date: Mon, 22 Feb 2016 15:53:50 +0000
Message-ID: <13368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13368
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is used in __fish_print_help, which is used for displaying all the
online documentation in fish.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13368
base-commit: b3faef0d9328446cf819fa897116aff28c10a9f9

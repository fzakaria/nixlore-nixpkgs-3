From: "monocell" <monocell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make emulator script run without tools in path
Date: Wed, 17 Sep 2014 19:03:31 +0000
Message-ID: <4131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4131
X-GitHub-Login: monocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the script created by emulateApp references adb and android without a complete path
in two places. Not sure if this is intentional, but it causes the script to fail if you happen to run it
without having those tools in your environment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4131
base-commit: d7124e8c3455210ebb645e2883775166745ba26a

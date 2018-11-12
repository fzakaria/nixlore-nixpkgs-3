From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "androidsdk: 25.2.5 -> 26.1.1, license agreement"
Date: Mon, 12 Nov 2018 11:03:02 +0000
Message-ID: <50263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50263
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 950608bae0b4fd15d603c5ec4686c170df85a1d3.

This broke the emulator: https://github.com/NixOS/nixpkgs/pull/49515#issuecomment-435571663

cc @clefru @nicknovitski

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50263
base-commit: 7cedee3c792404362b4adb93b1dd540029780e4c

From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qemu-vm: Make it possible to adjust RAM allocation at runtime
Date: Fri, 24 Feb 2017 02:21:11 +0000
Message-ID: <23129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23129
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is handy with things like `nixos-rebuild build-vm`, where there isn't a good way to expose the memorySize parameter to the user.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23129
base-commit: 53a2baabbeb29ce0180b0353deb623139f1808bd

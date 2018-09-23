From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: make firefox the default browser
Date: Sun, 23 Sep 2018 04:35:46 +0000
Message-ID: <47204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47204
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, the graphical installer has no way to open the manual. You can fix it yourself by installing any HTML browser but this might be unfamiliar to users new to NixOS and without any other way to open the manual. The downside is that it increases sizes for the graphical installer and VirtualBox appliance.

Fixes #46537

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47204
base-commit: bd13ef5944a01f02006bcd4caafaaeba6a52d323

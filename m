From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `sudo kate configuration.nix &` not asking for sudo permissions
Date: Sat, 23 Feb 2019 06:17:13 +0000
Message-ID: <56230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56230
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`sudo kate configuration.nix &` does not ask for sudo permissions before detaching from terminal, resulting in not running any process.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56230

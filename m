From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postfix: 2.11.5 -> 3.0.3
Date: Mon, 26 Oct 2015 10:59:58 +0000
Message-ID: <10620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10620
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There have been a few backwards-incompatible changes in the configuration options.  I have updated the nixos module to generate config files for the new version.  I have tested it both on a clean VM, and one that was running postfix 2.11 before.

Given that the nixos module doesn't work with postfix 2.8 and 2.11 anymore, is there any reason to keep the old versions?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10620
base-commit: faa7561a664cec5d846315120b181802c9428d5c

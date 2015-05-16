From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: add bird module
Date: Sat, 16 May 2015 23:07:31 +0000
Message-ID: <7860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7860
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

birdc and birdcl from the bird package need to be fixed to look in /var/run/ instead of prefix/var/run for bird.ctl.
I will look into this today.
Feedback for the current state is appreciated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7860
base-commit: 8f648b2d14db39b73d31d23d4fcbc54eb6f9d0e0

From: "andrewjss" <andrewjss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] google-chrome: add new dep on at_spi2_atk
Date: Fri, 26 Jan 2018 10:30:57 +0000
Message-ID: <34283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34283
X-GitHub-Login: andrewjss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #32978

(cherry picked from commit fa6c8beaab4567b0c5b7e887d1c0a41f1f7e8c7a)

Motivation for this change
Current google-chrome beta and fail to run because of a failure to open libatk-bridge-2.0.so.0.

Things done
Build on NixOS
Tested execution of google-chrome{stable,beta,unstable}
Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34283
base-commit: e79033b572a13a7b78ec7dc428f09e065bf26869

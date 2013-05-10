From: "himikof" <himikof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix python-webtest build with python 2.7
Date: Fri, 10 May 2013 14:39:18 +0000
Message-ID: <516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516
X-GitHub-Login: himikof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Webtest unconditionally depends on unittest2 on python 2.x, including 2.7. This fixes http://hydra.nixos.org/build/4933360 failure.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516
base-commit: f94835194620ed217b23a69a163f2d0905f3176e

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kde: add kdoctools to default environment
Date: Sun, 23 Sep 2018 05:08:27 +0000
Message-ID: <47205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47205
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

khelpcenter needs meinproc5 to work properly. Hopefully doesn’t effect
closure sizes too much - kdoctools is rather small.

Fixes #46539

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47205
base-commit: 7ac9e7558354a5318bc4d1a47082ce9dd1782516

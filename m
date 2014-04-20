From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openscad: fix segmentation fault while rendering
Date: Sun, 20 Apr 2014 10:05:31 +0000
Message-ID: <2329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2329
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Openscad results in segmentation fault while rendering if built with gcc-4.8.2, build with gcc-4.6 instead.

This pull request also updates cgal to version 4.4

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2329
base-commit: 5ed0347063e95aea44b0241cb22cbd9b2afcf77a

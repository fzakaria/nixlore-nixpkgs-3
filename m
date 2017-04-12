From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "NIX_CFLAGS" doesn't do anything
Date: Wed, 12 Apr 2017 07:08:00 +0000
Message-ID: <24837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24837
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A few packages have "NIX_CFLAGS" set even though it should be "NIX_CFLAGS_COMPILE". Here is the search:

https://github.com/NixOS/nixpkgs/search?utf8=✓&q=nix_cflags&type=

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24837

From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zerotierone: 1.0.2 -> 1.0.4 and fix for hardcoded path
Date: Fri, 21 Aug 2015 23:12:41 +0000
Message-ID: <9392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9392
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zerotier-one has a hardcoded path for /sbin/ip that it uses to set the IP address after connecting. This should fix that. Also, I added symlinks for the two helper scripts.

This is my first PR for nixpkgs, so let me know if I'm missing anything important.

cc @sjmackenzie

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9392
base-commit: 6d6eb1913a38adf6fcd5c7bbab1208da9dc6d456

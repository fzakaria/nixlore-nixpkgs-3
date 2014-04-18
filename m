From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-rebuild: changed $SHELL to /bin/sh
Date: Fri, 18 Apr 2014 14:06:18 +0000
Message-ID: <2312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2312
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$SHELL is not always bash, /bin/sh always is. This is a problem when running nixos-rebuild in fish.

$SHELL appears many times in nixpkgs. If I'm not mistaken, each occurence should be replaced by /bin/sh. Should I also do this ?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2312
base-commit: 1833b1a4cc6a77b5984542b0a73c3d1d6d9ad841

From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] WIP: Emacs Packages
Date: Mon, 25 May 2015 15:32:47 +0000
Message-ID: <7986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7986
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a WIP/preview of my (second) attempt at automatically generating our Emacs packages. This contains all of ELPA and MELPA unstable. This time, the packages are built from stable sources, so we won't have the problem of mysteriously disappearing packages!

Brave Emacs users: please test your favorite packages and report here if I've broken them! My branch is based on the latest `nixos-unstable` channel, so testing should require minimal rebuilding.

TODO:
- Stable MELPA packages
- Maintainer scripts to automatically regenerate versions and hashes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7986
base-commit: d7de6dad5fc4de83ca4c8fac93bd1a0243c45f71

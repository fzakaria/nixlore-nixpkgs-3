From: "richardlarocque" <richardlarocque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Move Loxodo package and add an icon
Date: Thu, 04 Jun 2015 06:50:04 +0000
Message-ID: <8168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8168
X-GitHub-Login: richardlarocque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a user-facing app, so I figured it made more sense for it to be a top-level package.  It was my mistake to hide it in python-packages.nix in the first place.

I also added a desktop file so the icon and menu entries show up properly.

This was built and tested on top of my nixos-unstable system (f93a8ee) then rebased on to master.  I don't expect any issues, but it's possible that the rebase could have introduced some bugs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8168
base-commit: a714ddcbd588432906497347b9613b6a32fca920

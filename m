From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add vit
Date: Sun, 05 Jul 2015 14:04:10 +0000
Message-ID: <8653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8653
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is **WIP**

This PR adds "VIT" the Visual Interactive Taskwarrior (curses interface to taskwarrior). Unfortunately it has a curses perl module as dependency, so I tried to package this as well, but it fails building.

Maybe some perl guy can have a look? I don't know one, so please feel free to notify one! :smile:

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8653
base-commit: ccce09a396fb6945eebb30ae820db45aee3487e4

From: "christianlask" <christianlask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: authentication not possible after nixos-rebuild from master
Date: Mon, 22 Sep 2014 10:12:49 +0000
Message-ID: <4201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4201
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @edolstra 

I built my NixOS from a fairly recent master (60933879e1e958140a41340cb67718af011bda05) and was unable to authenticate my user afterwards. 

I tested `sudo`, `xscreensaver` and logging in at a `TTY`. Neither works. I have to login as `root` to change my user's password in order to be enable to authenticate with my user again. 

This does not happen with the current state of `nixos-unstable` (41cd2d870ab7dc76913ba1cc2dc21e313732b4f1).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4201

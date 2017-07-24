From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package tests
Date: Mon, 24 Jul 2017 02:43:14 +0000
Message-ID: <27604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27604
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless I got lost in the package tree, I don't see any tests other than those in `nixos/tests`, which are effectively for the NixOS modules.

I want to start adding package tests, primarily for all those package I regularly update/maintain.

a) Where should I put those
b) How would I bootstrap them? (I want them to be run as part of the channel updates, not unlike the `nixos/tests` files)
c) Do we have concerns with Hydra build times if/when people were to start adding lots of tests?

/cc @vcunat @domenkozar @edolstra @shlevy @aszlig @fpletz @globin @joachifm @copumpkin @grahamc  (just pinging people who usually have good opinions on these things, anybody is welcome to provide feedback)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27604

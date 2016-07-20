From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unfree software is unintuitively hidden for new users
Date: Wed, 20 Jul 2016 17:50:18 +0000
Message-ID: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

New users try to install unfree software, search for it with `nix-env -qaP`, and find it missing. Some more enterprising users search nixpkgs on GitHub and find it is _definitely there_ but don't know how to find it.

Example chat where this happened: https://botbot.me/freenode/nixos/2016-07-20/?msg=69976623&page=9

Perhaps a way to improve this would be show the unfree software in the list, but with a note about it being unfree.
### Steps to reproduce
1. Be a new user who is evaluating NixOS/Nixpkgs
2. Try to install hipchat
3. Find it isn't in nix-env's list
4. Confirm it is in nixpkgs via GitHub
5. ??? until they find `{ allowUnfree = true; }` or ask in IRC

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17126

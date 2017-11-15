From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Wesnoth MacOS
Date: Wed, 15 Nov 2017 14:31:28 +0000
Message-ID: <31701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31701
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

These changes get Wesnoth building on MacOS.

However, graphics aren't being displayed correctly! The menu looks like this:

https://user-images.githubusercontent.com/19036/32840917-a20d5b40-c9de-11e7-8315-c7bdbcb4b63f.png

Does anyone have ideas on how to fix this? Currently I'm out of things to try.

/cc @LnL7 @copumpkin

Console log looks normal:
```
Battle for Wesnoth v1.12.6
Started on Wed Nov 15 08:25:00 2017

Fontconfig error: Cannot load default config file

Data directory: /nix/store/1w5vz4p6gp08xsk2w7a7h8g5hxkfb1zn-wesnoth-1.12.6/share/wesnoth
User configuration directory: /Users/mbauer/.config/wesnoth
User data directory: /Users/mbauer/.local/share/wesnoth/1.12
Cache directory: /Users/mbauer/.cache/wesnoth
Checking video mode: 800x600x32...
setting mode to 800x600x32
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31701
base-commit: dd5e6bcefcfa522590187b7306857acce236f508

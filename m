From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support custom keybindings
Date: Sun, 26 Feb 2017 14:14:42 +0000
Message-ID: <23213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23213
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Problem
Defining custom keybindings requires the creation of two separate mapping files for the `virtual-console` and the `xserver`.

# Solution
A uniform way to define keybindings inside `configuration.nix`.
These should then be converted and loaded by both `kbd` and `xmodmap` (xserver).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23213

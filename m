From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add basic nixos module for fish shell
Date: Wed, 07 Jan 2015 13:13:15 +0000
Message-ID: <5626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5626
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My approach on #5331 .

Please note that I'm a complete nixos newbie and I don't even know how to test this! I'm also not a fish shell user, actually, but I guess this is a rather trivial patch, so I tried it.

I copied all stuff I thought would be required for this from the zsh module in `nixos/modules/programs/zsh/`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5626
base-commit: 9a5da8168d0bb1cf64fb56f74a173cd135eaa9d6

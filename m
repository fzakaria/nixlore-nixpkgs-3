From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove ~/bin from NixOS path
Date: Mon, 07 May 2018 04:34:30 +0000
Message-ID: <40065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40065
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is kind of bugging me & I'm interested in seeing if anyone relies on it.

We add ~/bin to PATH in shells-environment.nix.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/shells-environment.nix#L171-L172

IMO we should encourage users to build Nix expressions themselves and avoid hardcoding directories like these.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40065

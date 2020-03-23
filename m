From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell warn when -p used with no arguments
Date: Mon, 23 Mar 2020 01:01:48 +0000
Message-ID: <83169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83169
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cost me a little time in  GuillaumeDesforges/haskell-nix-dev-template#7.

A warning is correct for -p with no arguments I believe, not sure about nix-shell -p in a directory with shell.nix.

Maybe a notice that shell.nix isn't being used?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83169

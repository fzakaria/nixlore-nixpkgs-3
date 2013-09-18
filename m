From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix optionSet definition in pkgs/lib/types.nix to be a type constructor
Date: Wed, 18 Sep 2013 04:03:56 +0000
Message-ID: <986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/986
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See line 75 of https://github.com/oxij/nixos/blob/6883f09e23f934f3bc9636f3620aac971bf8bef8/modules/config/shells-environment.nix for why this is needed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/986

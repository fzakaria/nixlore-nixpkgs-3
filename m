From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Harmonize nix and nixos "binaryCache" / "substituter" options
Date: Sat, 10 Nov 2018 12:57:54 +0000
Message-ID: <50165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50165
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand, nix configuration has deprecated usage of `binaryCaches` and `trustedBinaryCaches` in favor of `substituters` and `trustedSubstituters`.

Is there a reason this hasn't been reflected in the congruent NixOS `nix.*` options? Someone mentioned "not yet" in IRC some weeks ago, but I don't know if it's planned/blocked/etc.

Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50165

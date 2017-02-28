From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: security.dhparams: Incorrect docs
Date: Tue, 28 Feb 2017 18:16:28 +0000
Message-ID: <23290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23290
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I believe this is not correct: https://github.com/NixOS/nixpkgs/blob/940492cef5e0180dc8aec51777372748f5e496e9/nixos/modules/security/dhparams.nix#L9

It should be `security.dhparams.params = { ... }`.

cc @Ekleog

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23290

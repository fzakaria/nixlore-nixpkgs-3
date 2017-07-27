From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Maildir option not taken into account in postfix
Date: Thu, 27 Jul 2017 14:44:21 +0000
Message-ID: <27689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27689
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After seeing the notice about the deprecation of `extraConfig` in `/nixos/modules/services/mail/postfix.nix`, I decided to change my configuration, and spent some time trying to get postfix to still deliver my mail into `~/Maildir`.

I was using `home_mailbox = Maildir/` before. I don't know what the direction is for the new postfix configuration, but not being able to configure that is a problem.

## Technical details

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
17.09pre111388.00512470ec

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27689

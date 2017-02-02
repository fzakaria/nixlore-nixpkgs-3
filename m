From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xmonad: Fix ManageDocks bug
Date: Thu, 02 Feb 2017 18:57:01 +0000
Message-ID: <22380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22380
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This bug is present in the current version of Xmonad we ship:
  
https://wiki.haskell.org/Xmonad/Notable_changes_since_0.11#.2AURGENT.2A_Bug_in_0.12_ManageDocks

We should try and update the Xmonad version we install by default to include a fix for this bug, otherwise the out-of-the-box Xmonad user experience is frustrating.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22380

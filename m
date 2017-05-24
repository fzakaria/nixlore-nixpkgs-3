From: "montag451" <montag451@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: simple-scan has no icon
Date: Wed, 24 May 2017 10:39:32 +0000
Message-ID: <26054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26054
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Its desktop file specify that the icon is named simple-scan but no icon with such name exists. This commit e7cc2de7dda5ccb04e6d169158225072e4ff23b9  by @jraygauthier solves the problem but @peterhoeg has removed the fix in this commit f2c3e29ac47f24518968f3bcc3e8129476b8a887. I can submit a pull request to restore the fix but I would like to know if there is a reason why the fix has been removed before doing so.

## Technical details

* System: NixOS 17.03.1180.27b488f28e (Gorilla) with Gnome3
* Nix version: 1.11.8
* Nixpkgs version: 17.03.1180.27b488f28e
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26054

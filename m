From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Journaldriver was not added into the module list
Date: Thu, 15 Nov 2018 09:15:42 +0000
Message-ID: <50390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50390
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/06061b7188e6beafb9651dabdda316d19b9419a5/nixos/modules/services/logging/journaldriver.nix#L1

@tazjin 

`journaldriver` should be imported into the top-level module list, so that it is visible without manually importing this module.

Might be go if it goes in here.
https://github.com/NixOS/nixpkgs/blob/06061b7188e6beafb9651dabdda316d19b9419a5/nixos/modules/module-list.nix#L305

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50390

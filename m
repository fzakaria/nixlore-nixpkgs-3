From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: expose more postgresql initdb flags
Date: Thu, 22 Sep 2016 00:52:09 +0000
Message-ID: <18829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18829
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The line https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/postgresql.nix#L208

Does not use the value of `i18n.defaultLocale` but maybe it should?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18829

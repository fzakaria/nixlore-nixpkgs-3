From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vault: add ui
Date: Tue, 26 Jun 2018 13:42:44 +0000
Message-ID: <42614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42614
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since version `0.10.0` `vault` has a web ui which need `yarn` [to be build](https://github.com/hashicorp/vault/tree/master/ui#building-vault-ui-into-a-vault-binary). It looks like the derivation need to use `yarn2nix` but I can't wrap my head around how to do this inside this derivation. I didn't found any examples on doing this either.

Any help or orientation on how to achieve this is welcome.
This issue seems similar to #41378: `træfik` is written in go and also need `yarn` to build it's web ui.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42614

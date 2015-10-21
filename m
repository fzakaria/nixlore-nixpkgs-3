From: "aborsu" <aborsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Owncloud latest
Date: Wed, 21 Oct 2015 14:30:20 +0000
Message-ID: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update owncloud to 8.1.3
Add ca-bundle.crt to config folder
Add url prefix option set with "/owncloud" as default value
Fix document root to only be set if there is no url prefix defined

This has not been tested with existing owncloud instances so if anyone has the courage to do that it would be interesting.
Example config using this change can be found here.
https://github.com/aborsu/dotfiles-nix/blob/master/acelpb.nix

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10514
base-commit: 74ab083014837839cac0be0a9514469f74a20ec9

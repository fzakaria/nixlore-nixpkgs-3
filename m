From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The URL mentioned in default.nix when Nix is too old is broken
Date: Tue, 10 May 2016 01:59:53 +0000
Message-ID: <15344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15344
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/default.nix#L5 mentions https://nixos.org/wiki/How_to_update_when_Nix_is_too_old_to_evaluate_Nixpkgs, which points people to Hydra URLs that no longer work.

I remember a thread about improving that mechanism, but even if we don't do something fancy, we should have the URLs actually work. Now that the wiki is read-only, I'm not sure how best to fix it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15344

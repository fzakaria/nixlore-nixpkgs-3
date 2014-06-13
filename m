From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Added nitrogen package
Date: Fri, 13 Jun 2014 18:13:18 +0000
Message-ID: <2931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2931
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged nitrogen, a wallpaper utility, for Nix. There are a few cosmetic problems with the custom GTK icons not being loaded, but from this comment <https://github.com/NixOS/nixpkgs/issues/247#issuecomment-32018293> it looks like this is a known issue? Anyway, I'm not sure how to get GTK to find icons local to nitrogen in the nix store. But other than that nitrogen is working fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2931
base-commit: 13befa3979d6ac98a96880fba9a3239bc333e644

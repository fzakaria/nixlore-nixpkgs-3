From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aeson_0_11_3_0 broken in master
Date: Fri, 18 Aug 2017 16:10:09 +0000
Message-ID: <28372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28372
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti aeson_0_11_3_0 depends on `base-orphans >=0.5.3 && <0.6`, but this version no longer exists in `haskell-packages.nix`. I ran into this because `liquidhaskell` depends on that version of `aeson`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28372

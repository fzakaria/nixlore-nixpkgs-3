From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghcWithPackages: change name to differentiate from ghc
Date: Wed, 30 Sep 2015 12:33:08 +0000
Message-ID: <10153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10153
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whenever I see `building /nix/store/${hash}-ghc-${version}`, I fear I've done something wrong. Using "-wrapper-"  might be another way, but I took what is in the attribute name. It's also unclear to me whether to preserve the version in the name.

/cc @peti. This is also meant for 15.09.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10153
base-commit: 7696ac23b9738057ce268735585e9ee0ceaa0ad4

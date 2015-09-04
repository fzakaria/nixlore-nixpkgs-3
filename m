From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gup: new package
Date: Fri, 04 Sep 2015 05:21:47 +0000
Message-ID: <9653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9653
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on nixpkgs unstable.

Since I'm both the maintainer and upstream author, I wanted to reuse the .nix expressions from upstream, so I'm importing them directly. There was some recent discussion on the mailing list encouraging this (which is the only reason I realised this was seen possible), but let me know if there's anything wrong with it.

The upstream nix expression is here, if you want to see that too: https://github.com/gfxmonk/gup/blob/f185052e2177ed5e46720e6c6cfb529b96cd17e2/nix/gup-python.nix

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9653
base-commit: 923fd9d0278e2e9c9c8883401d32b7c894cd6f37

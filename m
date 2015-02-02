From: "bflyblue" <bflyblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Updated monad-journal and scotty
Date: Mon, 02 Feb 2015 13:41:09 +0000
Message-ID: <6099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6099
X-GitHub-Login: bflyblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a dependencies on monad-control 0.3, latest versions of both packages compile fine.

As far as I can tell only ghc-mod uses monad-journal which I tested.

I tried building a few packages that depend on scotty and they all seem fine as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6099
base-commit: 9c3a0d6e1ebaddce54cd4e17446d2d094f120216

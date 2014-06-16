From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haddocks for base libraries are missing source hyperlinks
Date: Mon, 16 Jun 2014 22:45:08 +0000
Message-ID: <2985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2985
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Another wrinkle.  All the haddocks for `base` are missing Source links.  It looks like I'll need to build a bootstrap `hscolour` using the same GHC binary that GHC will be built with, as a dependency of the GHC source build so that it can use it during the documentation phase.  Shouldn't be too difficult.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2985

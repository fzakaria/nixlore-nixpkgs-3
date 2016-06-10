From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bundlerEnv doesn't behave like most builders
Date: Fri, 10 Jun 2016 15:18:29 +0000
Message-ID: <16125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16125
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Namely, I can't call `overrideDerivation` on its to inject patches into it.

Not sure what is missing, but it would be nice if that worked. cc @cstrahan @pikajude 

(also, I could've sworn I filed a ticket on this in the past but I can't find it now. Apologies if it's a duplicate!)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16125

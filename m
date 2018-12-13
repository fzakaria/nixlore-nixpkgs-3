From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghc: Allow the use to pass extraBuildMk to append to mk/build.mk
Date: Thu, 13 Dec 2018 05:06:00 +0000
Message-ID: <51927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51927
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There appears to be no sane way currently to add custom stuff to
mk/build.mk short of copying out the GHC expression and changing it
through there.

###### Things done

Does not cause rebuild.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51927
base-commit: 47f008676fe3b77b9c8edda54db621a0dc16dd8e

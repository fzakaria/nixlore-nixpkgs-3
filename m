From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: doJailbreak pulls in GHC 7.8.x
Date: Mon, 20 Jul 2015 09:18:14 +0000
Message-ID: <8901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8901
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a project here where I'm using 7.10 Haskell package set but I have to manually jailbreak the package. This causes Cabal-1.20.x being pulled in which causes GHC 7.8.4 to be pulled in, at least if I'm reading the dependency graph correctly.

It'd be great if it could just use 7.10 instead of pulling a second compiler just to perform a jailbreak.

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8901

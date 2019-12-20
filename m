From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.GLUT: Fix freeglut.pc -> glut.pc
Date: Fri, 20 Dec 2019 14:08:26 +0000
Message-ID: <76073.c567936433@nixpkgs.nixlore.dev>
In-Reply-To: <76073@nixpkgs.nixlore.dev>
References: <76073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76073#issuecomment-567936433
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which upstream?

The authors of the Haskell package, e.g. https://github.com/haskell-opengl/GLUT/issues.

> We in nixpkgs add the wrong name with our patch.

What concerns me is that we have to patch that Cabal file in the first place. Why is that even necessary? It looks to me like upstream should add that dependency to their Cabal file.

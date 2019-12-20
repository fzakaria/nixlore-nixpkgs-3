From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.GLUT: Fix freeglut.pc -> glut.pc
Date: Fri, 20 Dec 2019 02:44:56 +0000
Message-ID: <76073.c567763861@nixpkgs.nixlore.dev>
In-Reply-To: <76073@nixpkgs.nixlore.dev>
References: <76073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76073#issuecomment-567763861
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My novice instincts says we should follow Arch Linux's choice to just add the freeglut.pc link.

@barryfm I have nothing against that, but i think my PR is still correct, because the [Haskell GLUT package](https://hackage.haskell.org/package/GLUT) seems to support any GLUT implementation, freeglut or normal glut, so I think it makes sense that the nixpkgs patch makes it search for a general `glut.pc`.

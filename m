From: "barryfm" <barryfm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeglut/Haskell problem
Date: Tue, 07 Jan 2025 17:09:08 +0000
Message-ID: <32280.c2575819894@nixpkgs.nixlore.dev>
In-Reply-To: <32280@nixpkgs.nixlore.dev>
References: <32280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32280#issuecomment-2575819894
X-GitHub-Login: barryfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not had a problem using flakes on `nixos-24.11` or a `nixpkgs-unstable` home-manager setup on Fedora-41.  I use both the Haskell GLUT and C.  The Haskell program seems to just work.
My C program uses  `libGL, libGLU, freeglut` as its dependencies in the `default.nix`.  In the Makefile I use `pkg-config gl glu glut` with `--cflags` and `--libs` to get its required libraries.

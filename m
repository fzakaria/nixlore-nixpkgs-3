From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Julia language: update to a fresh version
Date: Wed, 01 Aug 2012 09:44:52 +0000
Message-ID: <80.c7422943@nixpkgs.nixlore.dev>
In-Reply-To: <80@nixpkgs.nixlore.dev>
References: <80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80#issuecomment-7422943
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you mix a lapack built with one blas (atlas?) with openblas, in julia. Does that work? Does it have a test bench? I'd say that anything linked with lapack and a blas, needs lapack built with that blas.

I don't know that openblas; how is it different from be netlib blas? I think the openblas description should tell a bit about that.

Have you checked linux 32 and 64 bit? sometimes these fortran pieces have tricks.

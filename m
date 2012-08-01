From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Julia language: update to a fresh version
Date: Wed, 01 Aug 2012 12:45:54 +0000
Message-ID: <80.c7426351@nixpkgs.nixlore.dev>
In-Reply-To: <80@nixpkgs.nixlore.dev>
References: <80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80#issuecomment-7426351
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops. I read "either system BLAS or OpenBLAS". :)
Ok, then it may be that liblapack operations fail, as it is not built with openblas. You could override the liblapack passed to julia, for it to use openblas.

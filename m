From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas, mkl: also export unversioned libraries for linux
Date: Thu, 07 May 2020 21:36:10 +0000
Message-ID: <87134.c625509902@nixpkgs.nixlore.dev>
In-Reply-To: <87134@nixpkgs.nixlore.dev>
References: <87134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87134#issuecomment-625509902
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `-lblas` and `-llapack` should resolve to `blas.so.3` and `lapack.so.3 if `blas.so` and `lapack.so` are unavailable. But some other things might expect it to be there.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_dia:_2017-06-22_=E2=86=92_2020-04-07?=
Date: Wed, 08 Apr 2020 00:05:23 +0000
Message-ID: <84555.c610679432@nixpkgs.nixlore.dev>
In-Reply-To: <84555@nixpkgs.nixlore.dev>
References: <84555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84555#issuecomment-610679432
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Would you be willing to bisect the graphical glitches? Should take roughly eight steps.

(You would run `git bisect start master b86085dfe2b048a2d37d587adf8ceba6fb8bc43c` in the Dia repo, change the nixpkgs expression’s src to your dia checkout, and then build it and try to run it and mark the bisection step with `git bisect good/bad`.)

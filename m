From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build Haskell libraries that depend on OS X shared libraries
Date: Sat, 10 Sep 2016 20:36:00 +0000
Message-ID: <15759.c246137603@nixpkgs.nixlore.dev>
In-Reply-To: <15759@nixpkgs.nixlore.dev>
References: <15759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15759#issuecomment-246137603
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that passing `--with-gcc=clang` on the command line fixes this issue.

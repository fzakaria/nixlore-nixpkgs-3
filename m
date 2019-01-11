From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.09] python3.pkgs.txaio fails to build
Date: Fri, 11 Jan 2019 13:21:15 +0000
Message-ID: <53474.c453514718@nixpkgs.nixlore.dev>
In-Reply-To: <53474@nixpkgs.nixlore.dev>
References: <53474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53474#issuecomment-453514718
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually a build failure of `python3.pkgs.txaio` and was introduced by 52571d750de0f90205db62afa50dbe723e42be33.

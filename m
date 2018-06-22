From: "alexbiehl" <alexbiehl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell builder: Use $abi/$libname as --libsubdir
Date: Fri, 22 Jun 2018 19:04:33 +0000
Message-ID: <42224.c399549151@nixpkgs.nixlore.dev>
In-Reply-To: <42224@nixpkgs.nixlore.dev>
References: <42224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42224#issuecomment-399549151
X-GitHub-Login: alexbiehl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Peti does it make sense? `$pkgid` does not identify a package uniquely (basically it is pure coincidence that it worked before). Especially one that uses backpack. The combination of `$abi` and `$libname` however does. 

@ezyang or @hvr might give a more thorough answer.

From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.haskell.compiler.ghc883 is broken (bootstrap with ghc865-binary fails)
Date: Fri, 24 Apr 2020 19:27:40 +0000
Message-ID: <85924.c619199832@nixpkgs.nixlore.dev>
In-Reply-To: <85924@nixpkgs.nixlore.dev>
References: <85924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85924#issuecomment-619199832
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for the record, current versions of `master` (and `haskell-updates`) still have this issue. We'll try to build the package with 3c7ef6bcd85e3e133ac6f2ab5e238934d56d902e reverted to check whether the update of the boot compiler caused this problem.

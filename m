From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: add manpage
Date: Tue, 07 Nov 2017 21:39:00 +0000
Message-ID: <31344.c342631032@nixpkgs.nixlore.dev>
In-Reply-To: <31344@nixpkgs.nixlore.dev>
References: <31344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31344#issuecomment-342631032
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled the manpages by default for clang, but added `clang.man` and lowPrio `clang-manpages` pointing to a variant with the manpages enabled to avoid rebuilds.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/llvm/4/default.nix#L34-L38

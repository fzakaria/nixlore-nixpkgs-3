From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: remove -msse2 flag from haskell vector for current GHC head onwards
Date: Sun, 21 Apr 2019 18:47:51 +0000
Message-ID: <59291.c485273763@nixpkgs.nixlore.dev>
In-Reply-To: <59291@nixpkgs.nixlore.dev>
References: <59291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59291#issuecomment-485273763
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can probably proceed by moving that override into the compiler-specific overrides, so it would not be ported forward when GHC is released with that patch.

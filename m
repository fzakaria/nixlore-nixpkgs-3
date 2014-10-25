From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package sbv not recognized by ghc and ghci
Date: Sat, 25 Oct 2014 17:06:11 +0000
Message-ID: <4652.c60489451@nixpkgs.nixlore.dev>
In-Reply-To: <4652@nixpkgs.nixlore.dev>
References: <4652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4652#issuecomment-60489451
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should not list `ghc` in the package list to `ghcWithPackagesOld`. In fact, you should probably use `ghcWithPackages` instead, unless there's a very good reason to prefer the old version of that code.

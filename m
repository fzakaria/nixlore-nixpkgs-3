From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.ghc-mod is broken
Date: Sun, 11 Nov 2018 04:20:11 +0000
Message-ID: <36604.c437642677@nixpkgs.nixlore.dev>
In-Reply-To: <36604@nixpkgs.nixlore.dev>
References: <36604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36604#issuecomment-437642677
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK threre's no upstream release supporting GHC 8.4.x. I'm building `ghc-mod` and `cabal-helper` from alanz' unofficial forks and it seems to work well enough on 18.09 (https://github.com/DanielG/ghc-mod/issues/931).

From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package doesn't install properly if it has internal libraries
Date: Tue, 10 Jul 2018 17:51:57 +0000
Message-ID: <32631.c403910559@nixpkgs.nixlore.dev>
In-Reply-To: <32631@nixpkgs.nixlore.dev>
References: <32631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32631#issuecomment-403910559
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed on nixpkgs master (cac85f68122b1ffd77bc15c1b8eef9ec328693bf), `nix-build -A haskellPackages.cabal-helper` fails with the above.

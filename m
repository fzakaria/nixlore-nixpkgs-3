From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding gtk2hs-buildtools through overrides is not complete
Date: Thu, 25 Oct 2018 12:56:21 +0000
Message-ID: <48891.c433039664@nixpkgs.nixlore.dev>
In-Reply-To: <48891@nixpkgs.nixlore.dev>
References: <48891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48891#issuecomment-433039664
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haskell attribute sets do not have `overrideScope` like sets created with `makeScope` do, but you can override the overrides argument of the compiler packages. See https://nixos.org/nixpkgs/manual/#how-to-override-package-versions-in-a-compiler-specific-package-set  and https://nixos.org/nixpkgs/manual/#how-to-override-packages-in-all-compiler-specific-package-sets

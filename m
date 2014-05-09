From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use ghcWithPackages for cabal builder?
Date: Fri, 09 May 2014 09:19:43 +0000
Message-ID: <2577.c42647654@nixpkgs.nixlore.dev>
In-Reply-To: <2577@nixpkgs.nixlore.dev>
References: <2577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2577#issuecomment-42647654
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc-wrapper is used mostly for historical reasons. Another issue is that `ghcWithPackages` doesn't work with GHC 6.10.x.

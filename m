From: "themoritz" <themoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: react-flux can't be built with ghcjs.
Date: Tue, 25 Oct 2016 13:59:25 +0000
Message-ID: <16583.c256042512@nixpkgs.nixlore.dev>
In-Reply-To: <16583@nixpkgs.nixlore.dev>
References: <16583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16583#issuecomment-256042512
X-GitHub-Login: themoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here. For some reason, `ghcjs-base` is not listed in `libraryHaskellDepends` in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/hackage-packages.nix, although according to hackage, it's a dependency.

From: "codedmart" <codedmart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install ghc-7.8.4 with packages (cabal-install, cabal2nix, ghc-mod) on osx
Date: Mon, 27 Jul 2015 23:54:24 +0000
Message-ID: <9004.c125381283@nixpkgs.nixlore.dev>
In-Reply-To: <9004@nixpkgs.nixlore.dev>
References: <9004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9004#issuecomment-125381283
X-GitHub-Login: codedmart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley thanks to @Fuuzetsu I got it working, but the only way I can get it to work on OS X is with --option binary-cache "". Works fine in my nixos running in virtualbox.

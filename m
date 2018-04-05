From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Type coercion error in make-package-set while building
Date: Thu, 05 Apr 2018 20:53:49 +0000
Message-ID: <38487.c379073279@nixpkgs.nixlore.dev>
In-Reply-To: <38487@nixpkgs.nixlore.dev>
References: <38487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38487#issuecomment-379073279
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use `hoogle-local` anymore, not since `ghcWithHoogle` became a standard part of `haskellPackages`. I'd encourage building a nix environment (with `nix-shell` or `myEnvFun`) based on that instead.

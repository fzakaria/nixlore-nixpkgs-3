From: "alpmestan" <alpmestan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Fri, 25 Jul 2014 14:42:18 +0000
Message-ID: <2689.c50158907@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-50158907
X-GitHub-Login: alpmestan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just been bitten by this too. On _OS X 10.9.2_, just running:

``` bash
$ nix-env -i cabal-install
```

triggers this. Got myself a 7.8.3 through nix right before running this command.

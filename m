From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Thu, 02 Aug 2018 22:17:27 +0000
Message-ID: <44308.c410085353@nixpkgs.nixlore.dev>
In-Reply-To: <44308@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#issuecomment-410085353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44308&attempt_id=a388d222-fe12-467e-8ddf-da1ef7be9ecd)

Attempted: libtasn1, llvm, lzip

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/2m6lq3ipvrx7646i54smhnxzp010kmcp-gnutar-1.30/bin
patching script interpreter paths in /nix/store/2m6lq3ipvrx7646i54smhnxzp010kmcp-gnutar-1.30
strip is /nix/store/4q1c84f1ynfvsd85a932375sg0jc89v8-bootstrap-tools/bin/strip
patching script interpreter paths in /nix/store/dm2c2bkp4hil5458jv12jky9nmzjbvpi-gnutar-1.30-info
cannot build derivation '/nix/store/wkycfaq2qgi7bbcwsi5j9i34i5v7xnsm-stdenv-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/cpgi341jpi4m7r9rqwkkqwcj4ny4iaql-perl-5.24.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zpjzi3lc16rqbk42hmykl2nb8qwgh3qj-texinfo-6.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/221h94bljhcn7cr9h33dfmb3y0y0fpza-libtasn1-4.13.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/5n6slhf8wljazlysr2zwf4nfq6ja1fdm-lzip-1.20.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/221h94bljhcn7cr9h33dfmb3y0y0fpza-libtasn1-4.13.drv', '/nix/store/5n6slhf8wljazlysr2zwf4nfq6ja1fdm-lzip-1.20.drv', '/nix/store/v59c7dfga98aq48qcjwd0m7kj0amdy3r-llvm-5.0.2.drv' failed
```

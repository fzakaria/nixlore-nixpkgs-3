From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cozy: Disable on python2
Date: Sun, 09 Sep 2018 19:33:18 +0000
Message-ID: <46436.c419739219@nixpkgs.nixlore.dev>
In-Reply-To: <46436@nixpkgs.nixlore.dev>
References: <46436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46436#issuecomment-419739219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46436&attempt_id=eebf8ee6-8bbf-49e3-8eba-abb964277fc7)

Attempted: python36Packages.cozy

The following builds were skipped because they don't evaluate on x86_64-darwin: python27Packages.cozy

Partial log (click to expand)
```
copying path '/nix/store/0ps52ypab844xsvv00dwmhyzmyfyyqdx-python3.6-dictionaries-0.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/mg5wam1bqaszlnhqbqb7vyf2avwk9vmj-igraph' from 'https://cache.nixos.org'...
copying path '/nix/store/h09ihls755vdy4g74wym9c32sygj0q3n-python3.6-ordered-set-3.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/8bcss3fphgrxpifc433wxrz28m34fgjb-python3.6-oset-0.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/a6id1xffzkrmaj78qfzp46xxq3a5a1zy-python3.6-ply-3.11' from 'https://cache.nixos.org'...
copying path '/nix/store/r17xgkxrdgz5n6z4s5a4xsy7isx8z8d3-python3.6-python-igraph-0.7.1.post6' from 'https://cache.nixos.org'...
copying path '/nix/store/lrlj838jf3fglgfjhr3bfjj5kgqxwr0p-z3-4.7.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/07nc9wi27xglhf170dhkdldfhjr2qqjd-z3-4.7.1-python' from 'https://cache.nixos.org'...
copying path '/nix/store/pr5b6s0xhwjszpn51465x3rjgiy6y9sa-python3.6-cozy-2.0a1' from 'https://cache.nixos.org'...
/nix/store/pr5b6s0xhwjszpn51465x3rjgiy6y9sa-python3.6-cozy-2.0a1
```

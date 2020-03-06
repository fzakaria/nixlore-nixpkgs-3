From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell cabal multiple versions of same package
Date: Fri, 06 Mar 2020 11:36:48 +0000
Message-ID: <81889.c595729804@nixpkgs.nixlore.dev>
In-Reply-To: <81889@nixpkgs.nixlore.dev>
References: <81889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81889#issuecomment-595729804
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my ubuntu machine:

```
sundials@sundials:~/nix-reverse-deps-of-haskell-package$ nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/19.09.tar.gz -p nix-info --run\
 "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/3s75kd2k27m4s3va1zc4pr67c94wfqpw-nix-info
copying path '/nix/store/3s75kd2k27m4s3va1zc4pr67c94wfqpw-nix-info' from 'https://cache.nixos.org'...
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.0-1027-azure, Ubuntu, 18.04.2 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(sundials): `"nixpkgs-19.09pre186574.88d9f776091"`
 - nixpkgs: `/home/sundials/.nix-defexpr/channels/nixpkgs`

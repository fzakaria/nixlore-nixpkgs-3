From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.shell-conduit: fix build
Date: Sun, 25 Mar 2018 15:03:07 +0000
Message-ID: <37766.c375977069@nixpkgs.nixlore.dev>
In-Reply-To: <37766@nixpkgs.nixlore.dev>
References: <37766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37766#issuecomment-375977069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37766&attempt_id=2243159b-20cf-46e4-a42f-c841831f61b9)

Attempted: haskellPackages.shell-conduit

Partial log (click to expand)
```
Building test suite 'test' for resourcet-1.1.11..
<command line>: cannot satisfy -package-id hspec-2.4.8-EnFnwh8yhIr2rVLd6Gk2zM:
    hspec-2.4.8-EnFnwh8yhIr2rVLd6Gk2zM is unusable due to shadowed dependencies:
      QuickCheck-2.10.1-4Os66uOJMCzBKiZgTbIvyk hspec-core-2.4.8-KTyycE1zLDkDl64C2ODuq1 hspec-discover-2.4.8-KDtf7WjKY9d2mj17R8fwJF
    (use -v for more information)
builder for '/nix/store/xi5pzd1bfxb6kpgfq6fmaxwxnn2fgk37-resourcet-1.1.11.drv' failed with exit code 1
cannot build derivation '/nix/store/na0jqxrxpp8683668l5flqkcpvfq8chh-conduit-1.2.13.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kabk6mscz0sgmsjx6dnyvidqilwrsny6-conduit-extra-1.2.3.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qpcm8f3kwmjas3xsaj45prc7k9n1qn97-shell-conduit-4.6.1.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qpcm8f3kwmjas3xsaj45prc7k9n1qn97-shell-conduit-4.6.1.drv' failed
```

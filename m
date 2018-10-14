From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.shell-conduit: fix build
Date: Sun, 14 Oct 2018 19:13:01 +0000
Message-ID: <48015.c429653523@nixpkgs.nixlore.dev>
In-Reply-To: <48015@nixpkgs.nixlore.dev>
References: <48015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48015#issuecomment-429653523
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build this on both linux and darwin with three GHC releases, so it looks good to me.

```
$ nix build -f https://github.com/NixOS/nixpkgs/archive/096be6d9418e6ead24db1a56738d8a3086c298c5.tar.gz haskell.packages.{ghc843,ghc822,ghc802}.shell-conduit
```

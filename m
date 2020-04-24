From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.haskell.compiler.ghc883 is broken (bootstrap with ghc865-binary fails)
Date: Fri, 24 Apr 2020 13:43:22 +0000
Message-ID: <85924.c619018889@nixpkgs.nixlore.dev>
In-Reply-To: <85924@nixpkgs.nixlore.dev>
References: <85924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85924#issuecomment-619018889
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add to that: I pin a nixpkgs that works well in a submodule:

![image](https://user-images.githubusercontent.com/399535/80218962-2da56900-8642-11ea-8607-d4d5599148d4.png)

and the same in the `nixpkgs.file`:

https://github.com/nh2/static-haskell-nix/blob/acaffd5fb807aa78f106eb3b4a99b05d3a1ec043/nixpkgs.nix#L27-L28

On the issue: We've seen build failures on latest nixpkgs `master` with musl recently, hopefulyy they will be fixed soon!

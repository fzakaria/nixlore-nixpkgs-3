From: "CRogers" <CRogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Wed, 22 Oct 2014 22:17:17 +0000
Message-ID: <2689.c60164889@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-60164889
X-GitHub-Login: CRogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just removed my working ghc install and redownloaded the broken version. When build HsColor, it says 

```
Using haddock version 0.14.3 found on system at:
/nix/store/7qm58y8drjp4zmpagdmzrc330yhiyyi3-ghc-7.8.3/bin/haddock
```

When I ask for the haddock version I get this:

```
~ $ /nix/store/7qm58y8drjp4zmpagdmzrc330yhiyyi3-ghc-7.8.3/bin/haddock --version
Haddock version 0.14.3, (c) Simon Marlow 2006
Ported to use the GHC API by David Waern 2006-2008
```

I'm going to poke around a bit more but this stuff is a bit out of my league...

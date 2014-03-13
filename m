From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: GHC 7.6 gets nulled out "Haskell Platform"
Date: Thu, 13 Mar 2014 10:41:37 +0000
Message-ID: <309.c37519260@nixpkgs.nixlore.dev>
In-Reply-To: <309@nixpkgs.nixlore.dev>
References: <309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309#issuecomment-37519260
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I cannot reproduce that error. I get an error message if I try to install a non-existent version of Haskell Platform:

```
$ nix-env -iA haskellPackages_ghcHEAD.haskellPlatform
error: expression does not evaluate to a derivation (or a set or list of those)
```

Am I missing something?

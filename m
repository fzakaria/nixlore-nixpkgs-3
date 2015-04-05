From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellngPackages.idris standard libraries are missing from the derivation
Date: Sun, 05 Apr 2015 23:19:14 +0000
Message-ID: <7014.c89868665@nixpkgs.nixlore.dev>
In-Reply-To: <7014@nixpkgs.nixlore.dev>
References: <7014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7014#issuecomment-89868665
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now Idris builds but doesn't work properly

```
$ result/bin/idris
Can't find import Builtins
Can't find import Prelude
```

(I'm at b3f76d6030d8fed066611cf44895903a42902522.)

FWIW, Idris installed using cabal-install works.

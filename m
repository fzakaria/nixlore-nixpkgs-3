From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Packages Versions Mismatches
Date: Tue, 05 Jun 2018 04:57:47 +0000
Message-ID: <41473.c394581825@nixpkgs.nixlore.dev>
In-Reply-To: <41473@nixpkgs.nixlore.dev>
References: <41473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41473#issuecomment-394581825
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had once a similar , in some cases, jailbreak can solve it, for instance in your overlay
```
   yst = super.haskellPackages.yst.overrideAttrs (oldAttrs: {
     jailbreak = true;
  });

```

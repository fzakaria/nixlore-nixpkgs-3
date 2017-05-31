From: "Fresheyeball" <Fresheyeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List of strings in binaryCachePublicKeys borks nix.conf
Date: Wed, 31 May 2017 07:07:17 +0000
Message-ID: <25193.c305104038@nixpkgs.nixlore.dev>
In-Reply-To: <25193@nixpkgs.nixlore.dev>
References: <25193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25193#issuecomment-305104038
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I had:

```
    binaryCachePublicKeys =
      [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" 
       "hydra.dev.somatix.ai-1:H6ocVYt1qB/9NPLKy9OBsyrhbIGnPQkHxnoXlOD5nPs=" 
       "ryantrinkle.com-1:JJiAKaRv9mWgpVAz8dwewnZe0AzzEAzPkagE9SP5NWI=" ];
```

And it messed up. Or could I have had it wrong another way?

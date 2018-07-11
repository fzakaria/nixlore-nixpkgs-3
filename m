From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fanficfare: 2.26.0 -> 2.27.0
Date: Wed, 11 Jul 2018 12:35:19 +0000
Message-ID: <43346.c404153143@nixpkgs.nixlore.dev>
In-Reply-To: <43346@nixpkgs.nixlore.dev>
References: <43346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43346#issuecomment-404153143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43346&attempt_id=babbfb27-639e-404e-8ae7-f3001ee54b68)

The following builds were skipped because they don't evaluate on x86_64-darwin: fanficfare

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: 0.6.0 -> 0.7.0
Date: Fri, 21 Sep 2018 20:30:14 +0000
Message-ID: <47150.c423661787@nixpkgs.nixlore.dev>
In-Reply-To: <47150@nixpkgs.nixlore.dev>
References: <47150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47150#issuecomment-423661787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47150&attempt_id=a45f327f-175a-4e76-8a44-c6e00e51d359)

The following builds were skipped because they don't evaluate on x86_64-darwin: virglrenderer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

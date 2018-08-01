From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somatic-sniper: init 1.0.5.0
Date: Wed, 01 Aug 2018 19:35:15 +0000
Message-ID: <43403.c409695415@nixpkgs.nixlore.dev>
In-Reply-To: <43403@nixpkgs.nixlore.dev>
References: <43403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43403#issuecomment-409695415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43403&attempt_id=6fe72c8e-df30-4f82-b75d-e14765f43858)

The following builds were skipped because they don't evaluate on x86_64-darwin: somatic-sniper

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

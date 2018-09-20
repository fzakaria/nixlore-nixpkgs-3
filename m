From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numix-icon-theme-square: 18-08-17 -> 18.09.19
Date: Thu, 20 Sep 2018 17:46:23 +0000
Message-ID: <47019.c423273050@nixpkgs.nixlore.dev>
In-Reply-To: <47019@nixpkgs.nixlore.dev>
References: <47019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47019#issuecomment-423273050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47019&attempt_id=39cfa8aa-9eb6-444f-bd09-79c1bf5229c3)

The following builds were skipped because they don't evaluate on x86_64-darwin: numix-icon-theme-square

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdap: 3.19.1 -> 3.20.0
Date: Wed, 03 Oct 2018 17:55:26 +0000
Message-ID: <47785.c426734280@nixpkgs.nixlore.dev>
In-Reply-To: <47785@nixpkgs.nixlore.dev>
References: <47785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47785#issuecomment-426734280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47785&attempt_id=e6e41ada-5f46-4100-b84c-d553df585273)

The following builds were skipped because they don't evaluate on x86_64-darwin: libdap

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

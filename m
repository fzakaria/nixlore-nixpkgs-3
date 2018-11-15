From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valentina: 0.6.0.0a -> 0.6.1
Date: Thu, 15 Nov 2018 19:20:16 +0000
Message-ID: <50413.c439158561@nixpkgs.nixlore.dev>
In-Reply-To: <50413@nixpkgs.nixlore.dev>
References: <50413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50413#issuecomment-439158561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50413&attempt_id=8038291c-10dd-44ee-9d47-93f1a734b7bc)

The following builds were skipped because they don't evaluate on x86_64-darwin: valentina

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql17: init at 17.2.0.1
Date: Thu, 02 Aug 2018 01:58:45 +0000
Message-ID: <44140.c409780645@nixpkgs.nixlore.dev>
In-Reply-To: <44140@nixpkgs.nixlore.dev>
References: <44140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44140#issuecomment-409780645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44140&attempt_id=d0ed05c6-1f8c-4f10-9308-6273af8c0836)

The following builds were skipped because they don't evaluate on x86_64-darwin: unixODBCDrivers.msodbcsql17

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

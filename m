From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyper-haskell: 0.1.0.2 -> 0.2.1.0
Date: Fri, 10 Aug 2018 17:45:31 +0000
Message-ID: <44874.c412155818@nixpkgs.nixlore.dev>
In-Reply-To: <44874@nixpkgs.nixlore.dev>
References: <44874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44874#issuecomment-412155818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44874&attempt_id=87e92a68-4c69-4176-b480-d4cdb32411e1)

The following builds were skipped because they don't evaluate on x86_64-darwin: hyper-haskell

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

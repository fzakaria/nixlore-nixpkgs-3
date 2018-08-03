From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-bridge: init at 1.0.5-1
Date: Fri, 03 Aug 2018 13:12:46 +0000
Message-ID: <44346.c410248971@nixpkgs.nixlore.dev>
In-Reply-To: <44346@nixpkgs.nixlore.dev>
References: <44346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44346#issuecomment-410248971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44346&attempt_id=d7960ec9-1f44-4fdd-bb76-35c94b1ddebd)

The following builds were skipped because they don't evaluate on x86_64-darwin: protonmail-bridge

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

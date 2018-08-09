From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update: latte-dock 0.7.5 -> 0.8.0
Date: Thu, 09 Aug 2018 05:44:05 +0000
Message-ID: <44644.c411643523@nixpkgs.nixlore.dev>
In-Reply-To: <44644@nixpkgs.nixlore.dev>
References: <44644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44644#issuecomment-411643523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44644&attempt_id=fb6bee33-8339-4314-8d73-3b5dee82f5b0)

The following builds were skipped because they don't evaluate on x86_64-darwin: latte-dock

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: 0.4.3 -> 0.4.4
Date: Thu, 16 Aug 2018 20:05:10 +0000
Message-ID: <45144.c413668322@nixpkgs.nixlore.dev>
In-Reply-To: <45144@nixpkgs.nixlore.dev>
References: <45144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45144#issuecomment-413668322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45144&attempt_id=aa62af19-1fec-4135-9475-2f5c5fc9a456)

The following builds were skipped because they don't evaluate on x86_64-darwin: sc-controller

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: 1.0.0 -> 1.1.0
Date: Fri, 27 Apr 2018 08:03:01 +0000
Message-ID: <39568.c384896652@nixpkgs.nixlore.dev>
In-Reply-To: <39568@nixpkgs.nixlore.dev>
References: <39568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39568#issuecomment-384896652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39568&attempt_id=2884bded-e3ab-4281-a3ac-de70a8f83b2b)

The following builds were skipped because they don't evaluate on x86_64-darwin: pspg

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: 0.4.2 -> 0.4.3
Date: Wed, 30 May 2018 00:44:44 +0000
Message-ID: <41240.c392994326@nixpkgs.nixlore.dev>
In-Reply-To: <41240@nixpkgs.nixlore.dev>
References: <41240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41240#issuecomment-392994326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41240&attempt_id=65a740d8-cbc6-4558-96c2-2b0870e1ddc5)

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

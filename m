From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bspwm: 0.9.4 -> 0.9.5
Date: Fri, 27 Apr 2018 22:15:05 +0000
Message-ID: <39626.c385107765@nixpkgs.nixlore.dev>
In-Reply-To: <39626@nixpkgs.nixlore.dev>
References: <39626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39626#issuecomment-385107765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39626&attempt_id=93fcd31d-bcbf-449f-a30e-148a501dd82f)

The following builds were skipped because they don't evaluate on x86_64-darwin: bspwm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

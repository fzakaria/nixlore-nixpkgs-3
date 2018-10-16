From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fatsort: 1.4.2.439 -> 1.5.0.456
Date: Tue, 16 Oct 2018 05:38:34 +0000
Message-ID: <48515.c430107368@nixpkgs.nixlore.dev>
In-Reply-To: <48515@nixpkgs.nixlore.dev>
References: <48515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48515#issuecomment-430107368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48515&attempt_id=418ab7c1-1845-486e-b984-d92cc105badd)

The following builds were skipped because they don't evaluate on x86_64-darwin: fatsort

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

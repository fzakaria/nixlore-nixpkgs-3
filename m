From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r-prusa3d: 1.39.1 -> 1.39.2
Date: Thu, 10 May 2018 09:14:23 +0000
Message-ID: <40263.c387999742@nixpkgs.nixlore.dev>
In-Reply-To: <40263@nixpkgs.nixlore.dev>
References: <40263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40263#issuecomment-387999742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40263&attempt_id=cd9fac50-3f8b-4aab-a050-9b86acde4e51)

The following builds were skipped because they don't evaluate on x86_64-darwin: slic3r-prusa3d

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

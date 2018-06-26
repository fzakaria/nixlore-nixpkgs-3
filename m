From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: 0.5.1 -> 1.0.0
Date: Tue, 26 Jun 2018 19:32:32 +0000
Message-ID: <42624.c400435348@nixpkgs.nixlore.dev>
In-Reply-To: <42624@nixpkgs.nixlore.dev>
References: <42624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42624#issuecomment-400435348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42624&attempt_id=cd5ca050-d0c0-4f88-8f53-c8422a6df10e)

The following builds were skipped because they don't evaluate on x86_64-darwin: dwm-status

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

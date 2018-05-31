From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jl: 0.0.4 -> 0.0.5
Date: Thu, 31 May 2018 17:18:11 +0000
Message-ID: <41319.c393607099@nixpkgs.nixlore.dev>
In-Reply-To: <41319@nixpkgs.nixlore.dev>
References: <41319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41319#issuecomment-393607099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41319&attempt_id=3bf15b33-41d2-4c3b-b574-559a82853e97)

The following builds were skipped because they don't evaluate on aarch64-linux: jl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

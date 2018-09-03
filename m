From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: 2.1.302 -> 2.1.401
Date: Mon, 03 Sep 2018 20:11:46 +0000
Message-ID: <45979.c418186749@nixpkgs.nixlore.dev>
In-Reply-To: <45979@nixpkgs.nixlore.dev>
References: <45979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45979#issuecomment-418186749
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45979&attempt_id=6b37e357-697f-4c88-8ee3-65ed4ddb76ee)

The following builds were skipped because they don't evaluate on aarch64-linux: dotnet-sdk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

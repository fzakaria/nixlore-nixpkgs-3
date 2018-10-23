From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonfly-reverb: 0.9.1 -> 0.9.4
Date: Tue, 23 Oct 2018 10:37:48 +0000
Message-ID: <48691.c432194093@nixpkgs.nixlore.dev>
In-Reply-To: <48691@nixpkgs.nixlore.dev>
References: <48691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48691#issuecomment-432194093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48691&attempt_id=972fc2fd-35b3-4648-a5e8-eb4889aebc95)

The following builds were skipped because they don't evaluate on aarch64-linux: dragonfly-reverb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

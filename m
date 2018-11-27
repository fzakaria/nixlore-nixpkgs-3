From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonfly-reverb: 0.9.4 -> 1.0.0
Date: Tue, 27 Nov 2018 21:47:01 +0000
Message-ID: <51128.c442229469@nixpkgs.nixlore.dev>
In-Reply-To: <51128@nixpkgs.nixlore.dev>
References: <51128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51128#issuecomment-442229469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51128&attempt_id=f8bc6d25-0352-4282-bc64-1ae7b47cfa74)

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

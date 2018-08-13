From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.0.5-1 -> 1.0.6-1
Date: Mon, 13 Aug 2018 12:11:31 +0000
Message-ID: <44950.c412497241@nixpkgs.nixlore.dev>
In-Reply-To: <44950@nixpkgs.nixlore.dev>
References: <44950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44950#issuecomment-412497241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44950&attempt_id=820ee552-4532-461e-bd17-4fa62778e509)

The following builds were skipped because they don't evaluate on aarch64-linux: protonmail-bridge

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

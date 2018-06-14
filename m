From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-protocol: 0.12.13 -> 0.12.14
Date: Thu, 14 Jun 2018 04:45:29 +0000
Message-ID: <41962.c397168897@nixpkgs.nixlore.dev>
In-Reply-To: <41962@nixpkgs.nixlore.dev>
References: <41962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41962#issuecomment-397168897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41962&attempt_id=f2deb4bf-291a-42a4-b6cb-6c8684dd0cf1)

The following builds were skipped because they don't evaluate on x86_64-darwin: spice-protocol

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

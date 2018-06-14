From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-linuxbrowser: 0.3.1 -> 0.4.0
Date: Thu, 14 Jun 2018 07:50:22 +0000
Message-ID: <41978.c397204407@nixpkgs.nixlore.dev>
In-Reply-To: <41978@nixpkgs.nixlore.dev>
References: <41978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41978#issuecomment-397204407
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41978&attempt_id=413d9c00-97b9-43a4-8d50-21a5db732bab)

The following builds were skipped because they don't evaluate on x86_64-darwin: obs-linuxbrowser

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

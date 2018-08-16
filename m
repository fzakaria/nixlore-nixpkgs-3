From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-headers: 1.1.77.0 -> 1.1.82.0
Date: Thu, 16 Aug 2018 18:03:03 +0000
Message-ID: <45125.c413633774@nixpkgs.nixlore.dev>
In-Reply-To: <45125@nixpkgs.nixlore.dev>
References: <45125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45125#issuecomment-413633774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45125&attempt_id=2bd06637-67aa-4ee7-b69e-e9fe1d1e65e5)

The following builds were skipped because they don't evaluate on x86_64-darwin: vulkan-headers

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

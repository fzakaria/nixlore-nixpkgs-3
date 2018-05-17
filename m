From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krusader: 2.6.0 -> 2.7.0
Date: Thu, 17 May 2018 13:15:21 +0000
Message-ID: <40667.c389862096@nixpkgs.nixlore.dev>
In-Reply-To: <40667@nixpkgs.nixlore.dev>
References: <40667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40667#issuecomment-389862096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40667&attempt_id=e3618156-03e4-46d6-bca5-990d6f5e7ea9)

The following builds were skipped because they don't evaluate on x86_64-darwin: krusader

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albert: 0.14.15 -> 0.14.21
Date: Tue, 26 Jun 2018 19:32:53 +0000
Message-ID: <42626.c400435467@nixpkgs.nixlore.dev>
In-Reply-To: <42626@nixpkgs.nixlore.dev>
References: <42626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42626#issuecomment-400435467
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42626&attempt_id=6cf2b8d8-75e6-42c6-b30f-834d5bc00ec0)

The following builds were skipped because they don't evaluate on x86_64-darwin: albert

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

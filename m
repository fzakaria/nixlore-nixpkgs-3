From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radarr: 0.2.0.995 -> 0.2.0.1120
Date: Thu, 06 Sep 2018 18:58:59 +0000
Message-ID: <46185.c419205363@nixpkgs.nixlore.dev>
In-Reply-To: <46185@nixpkgs.nixlore.dev>
References: <46185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46185#issuecomment-419205363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46185&attempt_id=1f743434-a06c-405c-8008-6ccd1a27f76e)

The following builds were skipped because they don't evaluate on aarch64-linux: radarr

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-sensors-applet: 1.20.1 -> 1.20.2
Date: Sun, 24 Jun 2018 04:53:09 +0000
Message-ID: <42488.c399729211@nixpkgs.nixlore.dev>
In-Reply-To: <42488@nixpkgs.nixlore.dev>
References: <42488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42488#issuecomment-399729211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42488&attempt_id=d8df626e-e932-4bff-af09-26d8403c6b0e)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-sensors-applet

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

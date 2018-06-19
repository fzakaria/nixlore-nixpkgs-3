From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-icon-theme: 1.20.0 -> 1.20.1
Date: Tue, 19 Jun 2018 14:05:37 +0000
Message-ID: <42237.c398411003@nixpkgs.nixlore.dev>
In-Reply-To: <42237@nixpkgs.nixlore.dev>
References: <42237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42237#issuecomment-398411003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42237&attempt_id=8e12c738-c938-4c50-91d1-9620dd750c74)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-icon-theme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

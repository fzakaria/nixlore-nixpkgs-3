From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fanficfare: 3.0.0 -> 3.1.1
Date: Sat, 10 Nov 2018 06:04:49 +0000
Message-ID: <50128.c437561342@nixpkgs.nixlore.dev>
In-Reply-To: <50128@nixpkgs.nixlore.dev>
References: <50128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50128#issuecomment-437561342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50128&attempt_id=79106342-8b83-49a2-89b7-9a5bd1ffc92b)

The following builds were skipped because they don't evaluate on x86_64-darwin: fanficfare

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

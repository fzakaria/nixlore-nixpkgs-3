From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gpaste: 3.28.1 -> 3.28.2
Date: Fri, 20 Apr 2018 12:38:34 +0000
Message-ID: <39238.c383082597@nixpkgs.nixlore.dev>
In-Reply-To: <39238@nixpkgs.nixlore.dev>
References: <39238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39238#issuecomment-383082597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39238&attempt_id=2898e875-32f0-4274-b7f9-121382a9ca40)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnome3.gpaste

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

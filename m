From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-gtk: 0.34 -> 0.35
Date: Wed, 08 Aug 2018 07:05:20 +0000
Message-ID: <44675.c411308044@nixpkgs.nixlore.dev>
In-Reply-To: <44675@nixpkgs.nixlore.dev>
References: <44675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44675#issuecomment-411308044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44675&attempt_id=df455bac-6527-437c-a90c-b515eecc9404)

The following builds were skipped because they don't evaluate on x86_64-darwin: spice-gtk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

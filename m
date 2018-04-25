From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiotray-ng: 0.2.1 -> 0.2.2
Date: Wed, 25 Apr 2018 13:54:15 +0000
Message-ID: <39484.c384295175@nixpkgs.nixlore.dev>
In-Reply-To: <39484@nixpkgs.nixlore.dev>
References: <39484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39484#issuecomment-384295175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39484&attempt_id=3e695544-e5bf-4e44-9595-2f753a145656)

The following builds were skipped because they don't evaluate on x86_64-darwin: radiotray-ng

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

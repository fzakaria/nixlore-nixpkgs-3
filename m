From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencpn: 4.8.4 -> 4.8.8
Date: Sat, 10 Nov 2018 13:47:50 +0000
Message-ID: <50019.c437584995@nixpkgs.nixlore.dev>
In-Reply-To: <50019@nixpkgs.nixlore.dev>
References: <50019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50019#issuecomment-437584995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50019&attempt_id=fb26b4e5-66af-41ed-b9e7-51ee9fcc863b)

The following builds were skipped because they don't evaluate on aarch64-linux: opencpn

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

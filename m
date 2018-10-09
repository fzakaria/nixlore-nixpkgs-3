From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gramps: add support for recommended packages, add joncojonathan to maintainers
Date: Tue, 09 Oct 2018 15:03:21 +0000
Message-ID: <48010.c428228405@nixpkgs.nixlore.dev>
In-Reply-To: <48010@nixpkgs.nixlore.dev>
References: <48010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48010#issuecomment-428228405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48010&attempt_id=81bd8105-b5bb-4656-a9dd-81f5c1ab7e31)

The following builds were skipped because they don't evaluate on x86_64-darwin: gramps

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

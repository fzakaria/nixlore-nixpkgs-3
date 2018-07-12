From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-icon-theme: 2017-11-20 -> 2018-06-24
Date: Thu, 12 Jul 2018 23:28:06 +0000
Message-ID: <43419.c404681329@nixpkgs.nixlore.dev>
In-Reply-To: <43419@nixpkgs.nixlore.dev>
References: <43419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43419#issuecomment-404681329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43419&attempt_id=1a3b68f7-1f95-4ef2-ac55-7e624cca4ba2)

The following builds were skipped because they don't evaluate on x86_64-darwin: paper-icon-theme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

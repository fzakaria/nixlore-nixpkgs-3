From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-gtk-theme: 17.10.9 -> 17.10.10
Date: Sat, 10 Nov 2018 08:13:11 +0000
Message-ID: <50145.c437567066@nixpkgs.nixlore.dev>
In-Reply-To: <50145@nixpkgs.nixlore.dev>
References: <50145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50145#issuecomment-437567066
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50145&attempt_id=ff984fbe-1e27-445c-8add-a3b68c8ae224)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.deepin-gtk-theme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

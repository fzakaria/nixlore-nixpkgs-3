From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-gtk-theme: 17.10.8 -> 17.10.9
Date: Tue, 30 Oct 2018 02:29:10 +0000
Message-ID: <49432.c434149184@nixpkgs.nixlore.dev>
In-Reply-To: <49432@nixpkgs.nixlore.dev>
References: <49432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49432#issuecomment-434149184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49432&attempt_id=041f54de-e96a-4240-b9a6-76b2027aa031)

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

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm_gtk_greeter: 2.0.5 -> 2.0.6
Date: Thu, 20 Sep 2018 17:49:02 +0000
Message-ID: <47021.c423273918@nixpkgs.nixlore.dev>
In-Reply-To: <47021@nixpkgs.nixlore.dev>
References: <47021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47021#issuecomment-423273918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47021&attempt_id=cb4efaa3-6915-4eca-9d4a-1b79e52e2373)

The following builds were skipped because they don't evaluate on x86_64-darwin: lightdm_gtk_greeter

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

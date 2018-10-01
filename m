From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elementary-xfce-icon-theme: 0.13 -> 0.13.1
Date: Mon, 01 Oct 2018 19:25:59 +0000
Message-ID: <47614.c426032092@nixpkgs.nixlore.dev>
In-Reply-To: <47614@nixpkgs.nixlore.dev>
References: <47614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47614#issuecomment-426032092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47614&attempt_id=130d6dad-2504-4213-990b-4574dded3180)

The following builds were skipped because they don't evaluate on x86_64-darwin: elementary-xfce-icon-theme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

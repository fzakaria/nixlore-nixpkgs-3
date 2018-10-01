From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adapta-gtk-theme: 3.94.0.149 -> 3.95.0.1
Date: Mon, 01 Oct 2018 19:48:23 +0000
Message-ID: <47619.c426038848@nixpkgs.nixlore.dev>
In-Reply-To: <47619@nixpkgs.nixlore.dev>
References: <47619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47619#issuecomment-426038848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47619&attempt_id=6679130a-3437-4535-a930-2609db33f519)

The following builds were skipped because they don't evaluate on x86_64-darwin: adapta-gtk-theme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

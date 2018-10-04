From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetra-gtk-theme: 0.1.6 -> 0.2.0
Date: Thu, 04 Oct 2018 03:40:26 +0000
Message-ID: <47841.c426875094@nixpkgs.nixlore.dev>
In-Reply-To: <47841@nixpkgs.nixlore.dev>
References: <47841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47841#issuecomment-426875094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47841&attempt_id=45164fc7-7d00-4805-ae54-ec4c0c47ba74)

The following builds were skipped because they don't evaluate on x86_64-darwin: tetra-gtk-theme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

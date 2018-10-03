From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects: 4.3.5 -> 4.3.7
Date: Wed, 03 Oct 2018 11:49:20 +0000
Message-ID: <47738.c426607761@nixpkgs.nixlore.dev>
In-Reply-To: <47738@nixpkgs.nixlore.dev>
References: <47738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47738#issuecomment-426607761
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47738&attempt_id=6f71cfe5-8a61-4b11-8f1a-99c3475bc7cd)

The following builds were skipped because they don't evaluate on x86_64-darwin: pulseeffects

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

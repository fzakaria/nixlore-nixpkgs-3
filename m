From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects: 4.3.4 -> 4.3.5
Date: Thu, 20 Sep 2018 13:34:20 +0000
Message-ID: <46976.c423184944@nixpkgs.nixlore.dev>
In-Reply-To: <46976@nixpkgs.nixlore.dev>
References: <46976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46976#issuecomment-423184944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46976&attempt_id=9cd928b8-c1f6-440b-a0df-1793d8277ffc)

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

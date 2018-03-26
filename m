From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-pass: 1.5.3 -> 2.0.1
Date: Mon, 26 Mar 2018 04:21:46 +0000
Message-ID: <37839.c376042431@nixpkgs.nixlore.dev>
In-Reply-To: <37839@nixpkgs.nixlore.dev>
References: <37839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37839#issuecomment-376042431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37839&attempt_id=b7cdfc92-cfbb-4821-b4f5-fa6162f47b1b)

The following builds were skipped because they don't evaluate on x86_64-darwin: rofi-pass

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

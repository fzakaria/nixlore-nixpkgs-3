From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equilux-theme: 20180927 -> 20181029
Date: Mon, 19 Nov 2018 20:22:56 +0000
Message-ID: <50777.c440029433@nixpkgs.nixlore.dev>
In-Reply-To: <50777@nixpkgs.nixlore.dev>
References: <50777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50777#issuecomment-440029433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50777&attempt_id=d0183069-b5e3-4864-b493-fa3d92955893)

The following builds were skipped because they don't evaluate on x86_64-darwin: equilux-theme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

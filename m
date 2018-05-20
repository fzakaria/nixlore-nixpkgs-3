From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trackballs: 1.3.0 -> 1.3.1
Date: Sun, 20 May 2018 18:36:41 +0000
Message-ID: <40829.c390501939@nixpkgs.nixlore.dev>
In-Reply-To: <40829@nixpkgs.nixlore.dev>
References: <40829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40829#issuecomment-390501939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40829&attempt_id=7ae10842-bf2d-474c-a3ed-c274d6ae4501)

The following builds were skipped because they don't evaluate on x86_64-darwin: trackballs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

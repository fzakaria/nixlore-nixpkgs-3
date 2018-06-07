From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashplayer: 29.0.0.171 -> 30.0.0.113
Date: Thu, 07 Jun 2018 20:52:42 +0000
Message-ID: <41645.c395561068@nixpkgs.nixlore.dev>
In-Reply-To: <41645@nixpkgs.nixlore.dev>
References: <41645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41645#issuecomment-395561068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41645&attempt_id=3782ddb7-c0c1-45c9-b033-42c72e6e7562)

The following builds were skipped because they don't evaluate on x86_64-linux: flashplayer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

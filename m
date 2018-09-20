From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dtkcore: 2.0.9 -> 2.0.9.4
Date: Thu, 20 Sep 2018 22:51:52 +0000
Message-ID: <47072.c423359564@nixpkgs.nixlore.dev>
In-Reply-To: <47072@nixpkgs.nixlore.dev>
References: <47072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47072#issuecomment-423359564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47072&attempt_id=e31d6eb0-5dea-482f-9274-1934d2d3b559)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.dtkcore

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: 0.2.3 -> 0.2.4
Date: Thu, 18 Oct 2018 15:55:19 +0000
Message-ID: <48670.c431063768@nixpkgs.nixlore.dev>
In-Reply-To: <48670@nixpkgs.nixlore.dev>
References: <48670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48670#issuecomment-431063768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48670&attempt_id=e919e77b-7870-447d-8f83-1ed30e623944)

The following builds were skipped because they don't evaluate on x86_64-darwin: radiotray-ng

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

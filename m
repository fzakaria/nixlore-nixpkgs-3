From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch-bower: 2017-09-27 -> 0.8.1
Date: Sat, 29 Sep 2018 06:12:36 +0000
Message-ID: <47510.c425619598@nixpkgs.nixlore.dev>
In-Reply-To: <47510@nixpkgs.nixlore.dev>
References: <47510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47510#issuecomment-425619598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47510&attempt_id=db112813-4fda-456e-8d5f-61e1f99029c0)

The following builds were skipped because they don't evaluate on x86_64-darwin: notmuch-bower

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

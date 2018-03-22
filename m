From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdvdnav: 5.0.3 -> 6.0.0
Date: Thu, 22 Mar 2018 22:10:09 +0000
Message-ID: <37661.c375474016@nixpkgs.nixlore.dev>
In-Reply-To: <37661@nixpkgs.nixlore.dev>
References: <37661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37661#issuecomment-375474016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37661&attempt_id=4baa3bd9-c5cb-449b-abe4-0e05b9237f53)

The following builds were skipped because they don't evaluate on x86_64-darwin: libdvdnav

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fanficfare: 2.27.0 -> 2.28.0
Date: Fri, 17 Aug 2018 11:01:05 +0000
Message-ID: <45238.c413831344@nixpkgs.nixlore.dev>
In-Reply-To: <45238@nixpkgs.nixlore.dev>
References: <45238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45238#issuecomment-413831344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45238&attempt_id=5d30c4fd-7c81-4d59-af76-075233bbaeec)

The following builds were skipped because they don't evaluate on x86_64-darwin: fanficfare

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

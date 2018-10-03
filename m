From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 8.0.6 -> 8.0.7
Date: Wed, 03 Oct 2018 19:18:12 +0000
Message-ID: <47796.c426764624@nixpkgs.nixlore.dev>
In-Reply-To: <47796@nixpkgs.nixlore.dev>
References: <47796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47796#issuecomment-426764624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47796&attempt_id=027719e5-e730-402c-bf81-e6a464c7b985)

The following builds were skipped because they don't evaluate on x86_64-darwin: groonga

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

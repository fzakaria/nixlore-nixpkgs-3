From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherape: 0.9.13 -> 0.9.17
Date: Thu, 31 May 2018 21:16:34 +0000
Message-ID: <41332.c393683353@nixpkgs.nixlore.dev>
In-Reply-To: <41332@nixpkgs.nixlore.dev>
References: <41332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41332#issuecomment-393683353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41332&attempt_id=594f37ea-e57e-4914-ae66-d3a3fb54e5f9)

The following builds were skipped because they don't evaluate on x86_64-darwin: etherape

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

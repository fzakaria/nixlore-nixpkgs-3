From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cytoscape: 3.6.0 -> 3.6.1
Date: Wed, 11 Apr 2018 08:43:44 +0000
Message-ID: <38740.c380375327@nixpkgs.nixlore.dev>
In-Reply-To: <38740@nixpkgs.nixlore.dev>
References: <38740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38740#issuecomment-380375327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38740&attempt_id=fdc17aa4-857f-4338-9f20-84818818e1aa)

The following builds were skipped because they don't evaluate on aarch64-linux: cytoscape

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coursera-dl: 0.10.0 -> 0.11.4
Date: Sat, 07 Jul 2018 14:30:29 +0000
Message-ID: <43050.c403219600@nixpkgs.nixlore.dev>
In-Reply-To: <43050@nixpkgs.nixlore.dev>
References: <43050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43050#issuecomment-403219600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43050&attempt_id=f47b0ed3-51d0-4418-8a78-df6a248c9282)

The following builds were skipped because they don't evaluate on aarch64-linux: coursera-dl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

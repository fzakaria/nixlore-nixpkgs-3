From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann_c_client: 1.10.2 -> 1.10.3
Date: Fri, 24 Aug 2018 03:52:30 +0000
Message-ID: <45540.c415643239@nixpkgs.nixlore.dev>
In-Reply-To: <45540@nixpkgs.nixlore.dev>
References: <45540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45540#issuecomment-415643239
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45540&attempt_id=31b5db60-d07f-453c-b357-dbfc8534b4a5)

The following builds were skipped because they don't evaluate on x86_64-darwin: riemann_c_client

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

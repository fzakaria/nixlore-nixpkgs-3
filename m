From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann: 0.3.0 -> 0.3.1
Date: Thu, 24 May 2018 18:36:31 +0000
Message-ID: <41044.c391816870@nixpkgs.nixlore.dev>
In-Reply-To: <41044@nixpkgs.nixlore.dev>
References: <41044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41044#issuecomment-391816870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41044&attempt_id=459777b2-7dee-4489-a0ce-9f59b132f0c3)

The following builds were skipped because they don't evaluate on aarch64-linux: riemann

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

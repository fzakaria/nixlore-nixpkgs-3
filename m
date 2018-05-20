From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metabase: 0.29.2 -> 0.29.3
Date: Sun, 20 May 2018 23:45:13 +0000
Message-ID: <40848.c390521970@nixpkgs.nixlore.dev>
In-Reply-To: <40848@nixpkgs.nixlore.dev>
References: <40848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40848#issuecomment-390521970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40848&attempt_id=eeb1a88a-5a1e-4a87-8d2e-b8f32d2e7ff0)

The following builds were skipped because they don't evaluate on aarch64-linux: metabase

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

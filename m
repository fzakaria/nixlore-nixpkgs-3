From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metabase: 0.29.3 -> 0.30.0
Date: Fri, 17 Aug 2018 04:36:52 +0000
Message-ID: <45182.c413755161@nixpkgs.nixlore.dev>
In-Reply-To: <45182@nixpkgs.nixlore.dev>
References: <45182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45182#issuecomment-413755161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45182&attempt_id=df4bab6b-40b0-4514-8aad-69752df1a7d7)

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

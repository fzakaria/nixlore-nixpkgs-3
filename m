From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groovy: 2.4.15 -> 2.5.0
Date: Wed, 30 May 2018 23:58:16 +0000
Message-ID: <41270.c393356717@nixpkgs.nixlore.dev>
In-Reply-To: <41270@nixpkgs.nixlore.dev>
References: <41270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41270#issuecomment-393356717
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41270&attempt_id=892fec95-e636-40c6-9f16-65accbf10b5e)

The following builds were skipped because they don't evaluate on aarch64-linux: groovy

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

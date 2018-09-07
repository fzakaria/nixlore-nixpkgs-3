From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josm: 14066 -> 14178
Date: Fri, 07 Sep 2018 02:13:15 +0000
Message-ID: <46260.c419298317@nixpkgs.nixlore.dev>
In-Reply-To: <46260@nixpkgs.nixlore.dev>
References: <46260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46260#issuecomment-419298317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46260&attempt_id=f27f6518-2714-49f5-b6a2-b0c0ad66e657)

The following builds were skipped because they don't evaluate on aarch64-linux: josm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

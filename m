From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyway: 5.1.3 -> 5.1.4
Date: Sun, 08 Jul 2018 11:16:44 +0000
Message-ID: <43200.c403280455@nixpkgs.nixlore.dev>
In-Reply-To: <43200@nixpkgs.nixlore.dev>
References: <43200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43200#issuecomment-403280455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43200&attempt_id=f6ac9f45-ce4f-4fd6-bea4-b2fea958a25c)

The following builds were skipped because they don't evaluate on aarch64-linux: flyway

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

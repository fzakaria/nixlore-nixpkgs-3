From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: 3.6.0 -> 3.6.1
Date: Mon, 30 Apr 2018 21:30:50 +0000
Message-ID: <39754.c385534949@nixpkgs.nixlore.dev>
In-Reply-To: <39754@nixpkgs.nixlore.dev>
References: <39754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39754#issuecomment-385534949
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39754&attempt_id=887772fc-a218-45bc-84e3-486d2f6527fd)

The following builds were skipped because they don't evaluate on aarch64-linux: liquibase

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

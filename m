From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igv: 2.4.13 -> 2.4.14
Date: Fri, 17 Aug 2018 08:35:43 +0000
Message-ID: <45217.c413797402@nixpkgs.nixlore.dev>
In-Reply-To: <45217@nixpkgs.nixlore.dev>
References: <45217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45217#issuecomment-413797402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45217&attempt_id=7cc7e1c7-9fc7-4071-8a70-7a078afc4211)

The following builds were skipped because they don't evaluate on aarch64-linux: igv

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

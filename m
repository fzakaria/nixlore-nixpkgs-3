From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxipng: 1.0.1 -> 2.1.0
Date: Sun, 05 Aug 2018 09:47:41 +0000
Message-ID: <44488.c410508309@nixpkgs.nixlore.dev>
In-Reply-To: <44488@nixpkgs.nixlore.dev>
References: <44488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44488#issuecomment-410508309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44488&attempt_id=b60d332a-d3f7-4766-93d1-419da5988568)

The following builds were skipped because they don't evaluate on aarch64-linux: oxipng

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

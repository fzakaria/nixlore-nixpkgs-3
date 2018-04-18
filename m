From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visualvm: 1.3.9 -> 1.4
Date: Wed, 18 Apr 2018 18:25:38 +0000
Message-ID: <39095.c382483447@nixpkgs.nixlore.dev>
In-Reply-To: <39095@nixpkgs.nixlore.dev>
References: <39095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39095#issuecomment-382483447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39095&attempt_id=284755a5-b4d3-4a46-a116-ab812368fdcf)

The following builds were skipped because they don't evaluate on aarch64-linux: visualvm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

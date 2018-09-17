From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greybird: 3.22.7 -> 3.22.9
Date: Mon, 17 Sep 2018 14:53:50 +0000
Message-ID: <46787.c422049122@nixpkgs.nixlore.dev>
In-Reply-To: <46787@nixpkgs.nixlore.dev>
References: <46787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46787#issuecomment-422049122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46787&attempt_id=2f417eca-db8b-4eb3-89d9-b742316c9de6)

The following builds were skipped because they don't evaluate on x86_64-linux: greybird

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

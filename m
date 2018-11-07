From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makemkv: 1.12.3 -> 1.14.0
Date: Wed, 07 Nov 2018 19:57:15 +0000
Message-ID: <49878.c436756838@nixpkgs.nixlore.dev>
In-Reply-To: <49878@nixpkgs.nixlore.dev>
References: <49878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49878#issuecomment-436756838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49878&attempt_id=c94505f4-89b1-4b23-931c-a20b767ac071)

The following builds were skipped because they don't evaluate on x86_64-linux: makemkv

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

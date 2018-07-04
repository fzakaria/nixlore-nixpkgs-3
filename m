From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-icon-theme: 1.20.1 -> 1.21.0
Date: Wed, 04 Jul 2018 06:11:53 +0000
Message-ID: <42995.c402373915@nixpkgs.nixlore.dev>
In-Reply-To: <42995@nixpkgs.nixlore.dev>
References: <42995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42995#issuecomment-402373915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42995&attempt_id=fb5b5ae2-5fab-4986-b9a1-6c7290552374)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-icon-theme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

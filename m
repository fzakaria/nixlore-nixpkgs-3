From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-themes: 3.22.17 -> 3.22.18
Date: Fri, 17 Aug 2018 05:05:58 +0000
Message-ID: <45185.c413758725@nixpkgs.nixlore.dev>
In-Reply-To: <45185@nixpkgs.nixlore.dev>
References: <45185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45185#issuecomment-413758725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45185&attempt_id=ddc9c3a9-3b13-45eb-8029-7daf43c36bf8)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-themes

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

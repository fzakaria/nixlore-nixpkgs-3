From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.2.60 -> 1.2.61
Date: Fri, 24 Aug 2018 10:20:18 +0000
Message-ID: <45565.c415718173@nixpkgs.nixlore.dev>
In-Reply-To: <45565@nixpkgs.nixlore.dev>
References: <45565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45565#issuecomment-415718173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45565&attempt_id=52cbce8c-ea43-4b87-99ab-5a8477c77276)

The following builds were skipped because they don't evaluate on aarch64-linux: kotlin

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

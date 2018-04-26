From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwps: 0.4.8 -> 0.4.9
Date: Thu, 26 Apr 2018 10:13:41 +0000
Message-ID: <39533.c384587557@nixpkgs.nixlore.dev>
In-Reply-To: <39533@nixpkgs.nixlore.dev>
References: <39533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39533#issuecomment-384587557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39533&attempt_id=b95c70a5-03e8-4bf7-bf9c-fa11ff6e8c01)

The following builds were skipped because they don't evaluate on x86_64-darwin: libwps

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

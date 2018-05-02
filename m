From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webtorrent_desktop: 0.19.0 -> 0.20.0
Date: Wed, 02 May 2018 15:52:03 +0000
Message-ID: <39861.c386026609@nixpkgs.nixlore.dev>
In-Reply-To: <39861@nixpkgs.nixlore.dev>
References: <39861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39861#issuecomment-386026609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39861&attempt_id=3c1d7231-c214-49b0-a268-d16c77c12f52)

The following builds were skipped because they don't evaluate on aarch64-linux: webtorrent_desktop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

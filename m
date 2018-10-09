From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashplayer: 31.0.0.108 -> 31.0.0.122
Date: Tue, 09 Oct 2018 21:54:00 +0000
Message-ID: <48126.c428366267@nixpkgs.nixlore.dev>
In-Reply-To: <48126@nixpkgs.nixlore.dev>
References: <48126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48126#issuecomment-428366267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48126&attempt_id=a3b85684-a900-4636-ad8d-79701b1d43f5)

The following builds were skipped because they don't evaluate on aarch64-linux: flashplayer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

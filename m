From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metabase: 0.29.0 -> 0.29.2
Date: Mon, 14 May 2018 08:27:09 +0000
Message-ID: <40480.c388737061@nixpkgs.nixlore.dev>
In-Reply-To: <40480@nixpkgs.nixlore.dev>
References: <40480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40480#issuecomment-388737061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40480&attempt_id=19874df4-99fa-4a8b-873f-a2e1851bf24b)

The following builds were skipped because they don't evaluate on aarch64-linux: metabase

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

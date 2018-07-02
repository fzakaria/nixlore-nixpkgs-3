From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] meguca: 2018-05-26 -> 2018-06-11
Date: Mon, 02 Jul 2018 13:04:44 +0000
Message-ID: <41823.c401797429@nixpkgs.nixlore.dev>
In-Reply-To: <41823@nixpkgs.nixlore.dev>
References: <41823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41823#issuecomment-401797429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41823&attempt_id=2208c81a-8517-40e7-8644-75273aecbb58)

The following builds were skipped because they don't evaluate on aarch64-linux: meguca

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

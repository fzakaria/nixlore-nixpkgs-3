From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] springLobby: 0.255 -> 0.264
Date: Tue, 05 Jun 2018 22:40:29 +0000
Message-ID: <41508.c394883207@nixpkgs.nixlore.dev>
In-Reply-To: <41508@nixpkgs.nixlore.dev>
References: <41508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41508#issuecomment-394883207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41508&attempt_id=edf60711-1041-445c-99e1-e4b685955c8c)

The following builds were skipped because they don't evaluate on aarch64-linux: springLobby

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

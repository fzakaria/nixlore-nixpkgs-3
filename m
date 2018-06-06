From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] springLobby: 0.255 -> 0.264
Date: Wed, 06 Jun 2018 00:34:06 +0000
Message-ID: <41508.c394902905@nixpkgs.nixlore.dev>
In-Reply-To: <41508@nixpkgs.nixlore.dev>
References: <41508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41508#issuecomment-394902905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41508&attempt_id=2512f734-4fe5-42ef-a9d8-5263097083f2)

The following builds were skipped because they don't evaluate on x86_64-darwin: springLobby

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

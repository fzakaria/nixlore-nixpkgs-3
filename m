From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: 0.9.0.2018-03-31 -> 0.9.0.2018-06-22
Date: Sun, 24 Jun 2018 22:53:13 +0000
Message-ID: <42403.c399794888@nixpkgs.nixlore.dev>
In-Reply-To: <42403@nixpkgs.nixlore.dev>
References: <42403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42403#issuecomment-399794888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42403&attempt_id=6670283b-6f28-4e7a-83ff-c0acf29085d0)

The following builds were skipped because they don't evaluate on x86_64-darwin: i3status-rust

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

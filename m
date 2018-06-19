From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avidemux: 2.7.0 -> 2.7.1
Date: Tue, 19 Jun 2018 12:56:20 +0000
Message-ID: <42218.c398388898@nixpkgs.nixlore.dev>
In-Reply-To: <42218@nixpkgs.nixlore.dev>
References: <42218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42218#issuecomment-398388898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42218&attempt_id=e71fce71-0b95-4502-9e34-da3b17d22fef)

The following builds were skipped because they don't evaluate on aarch64-linux: avidemux

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

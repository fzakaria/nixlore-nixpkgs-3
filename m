From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update bitwig studio to 2.3.5
Date: Tue, 07 Aug 2018 05:52:18 +0000
Message-ID: <44579.c410941366@nixpkgs.nixlore.dev>
In-Reply-To: <44579@nixpkgs.nixlore.dev>
References: <44579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44579#issuecomment-410941366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44579&attempt_id=96c387ed-db2c-4fdd-b383-2663c3a600a7)

The following builds were skipped because they don't evaluate on x86_64-linux: bitwig-studio

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

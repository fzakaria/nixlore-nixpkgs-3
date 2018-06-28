From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 2.2.123200.0405 -> 2.2.128100.0627
Date: Thu, 28 Jun 2018 21:52:12 +0000
Message-ID: <42742.c401184588@nixpkgs.nixlore.dev>
In-Reply-To: <42742@nixpkgs.nixlore.dev>
References: <42742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42742#issuecomment-401184588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42742&attempt_id=f2409547-afb8-41cd-b8ef-33d55d5e081d)

The following builds were skipped because they don't evaluate on x86_64-linux: zoom-us

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

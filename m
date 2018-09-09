From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lidarr: init at 0.3.1.471
Date: Sun, 09 Sep 2018 10:29:53 +0000
Message-ID: <46416.c419705571@nixpkgs.nixlore.dev>
In-Reply-To: <46416@nixpkgs.nixlore.dev>
References: <46416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46416#issuecomment-419705571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46416&attempt_id=4ee01d3a-c706-4181-82e7-740e496815c8)

The following builds were skipped because they don't evaluate on aarch64-linux: lidarr

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

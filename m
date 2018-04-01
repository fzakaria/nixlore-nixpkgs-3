From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaByDagoma: init at 1520506579
Date: Sun, 01 Apr 2018 11:33:15 +0000
Message-ID: <38075.c377780563@nixpkgs.nixlore.dev>
In-Reply-To: <38075@nixpkgs.nixlore.dev>
References: <38075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38075#issuecomment-377780563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38075&attempt_id=89f1c9ac-d192-4607-8749-f80a86ea9bc3)

The following builds were skipped because they don't evaluate on x86_64-darwin: curaByDagoma

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-applet-volumewin7mixer: init at v23
Date: Sat, 29 Sep 2018 18:41:40 +0000
Message-ID: <46045.c425666938@nixpkgs.nixlore.dev>
In-Reply-To: <46045@nixpkgs.nixlore.dev>
References: <46045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46045#issuecomment-425666938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46045&attempt_id=30b41175-870c-4b90-b315-eb9ff50fcc13)

The following builds were skipped because they don't evaluate on x86_64-darwin: plasma-applet-volumewin7mixer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

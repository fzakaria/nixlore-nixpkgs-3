From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materia-theme: 20180110 -> 20180321
Date: Thu, 29 Mar 2018 11:22:11 +0000
Message-ID: <38036.c377204724@nixpkgs.nixlore.dev>
In-Reply-To: <38036@nixpkgs.nixlore.dev>
References: <38036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38036#issuecomment-377204724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38036&attempt_id=3d2d1c38-18c5-4728-987d-bf7a8283f78a)

The following builds were skipped because they don't evaluate on x86_64-darwin: materia-theme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

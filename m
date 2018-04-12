From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marp: 0.0.11 -> 0.0.12
Date: Thu, 12 Apr 2018 11:58:17 +0000
Message-ID: <38839.c380780026@nixpkgs.nixlore.dev>
In-Reply-To: <38839@nixpkgs.nixlore.dev>
References: <38839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38839#issuecomment-380780026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38839&attempt_id=d2231d39-1069-4f8b-be08-d17680c4ed2e)

The following builds were skipped because they don't evaluate on aarch64-linux: marp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

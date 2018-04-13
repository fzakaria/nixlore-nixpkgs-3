From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgtpuzzles: 20171029.69773d8 -> 20180409.d95f476
Date: Fri, 13 Apr 2018 20:20:41 +0000
Message-ID: <38914.c381250670@nixpkgs.nixlore.dev>
In-Reply-To: <38914@nixpkgs.nixlore.dev>
References: <38914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38914#issuecomment-381250670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38914&attempt_id=6a5c62d9-146a-4773-9a39-b0ca4a86cb34)

The following builds were skipped because they don't evaluate on x86_64-darwin: sgtpuzzles

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

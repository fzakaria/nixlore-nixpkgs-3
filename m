From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weka: 3.8.2 -> 3.9.2
Date: Thu, 05 Apr 2018 16:49:20 +0000
Message-ID: <38478.c379002215@nixpkgs.nixlore.dev>
In-Reply-To: <38478@nixpkgs.nixlore.dev>
References: <38478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38478#issuecomment-379002215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38478&attempt_id=90358e61-e24f-4b6b-8868-c5a86926ed82)

The following builds were skipped because they don't evaluate on aarch64-linux: weka

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

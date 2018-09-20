From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.160 -> 0.10.198
Date: Thu, 20 Sep 2018 18:22:41 +0000
Message-ID: <47026.c423284540@nixpkgs.nixlore.dev>
In-Reply-To: <47026@nixpkgs.nixlore.dev>
References: <47026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47026#issuecomment-423284540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47026&attempt_id=9a3820a0-4210-401d-b085-4ee92b4071b3)

The following builds were skipped because they don't evaluate on aarch64-linux: jackett

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

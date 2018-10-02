From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.198 -> 0.10.250
Date: Tue, 02 Oct 2018 10:28:24 +0000
Message-ID: <47652.c426225313@nixpkgs.nixlore.dev>
In-Reply-To: <47652@nixpkgs.nixlore.dev>
References: <47652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47652#issuecomment-426225313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47652&attempt_id=6ffe0edc-87f1-4210-be5e-9cfb6e6fa696)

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

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makemkv: 1.14.0 -> 1.14.1
Date: Fri, 16 Nov 2018 09:14:09 +0000
Message-ID: <50437.c439329940@nixpkgs.nixlore.dev>
In-Reply-To: <50437@nixpkgs.nixlore.dev>
References: <50437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50437#issuecomment-439329940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50437&attempt_id=66ed8815-aaac-4207-8444-1a9f3d4503a2)

The following builds were skipped because they don't evaluate on aarch64-linux: makemkv

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

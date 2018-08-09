From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librealsense: 2.13.0 -> 2.14.1
Date: Thu, 09 Aug 2018 14:50:34 +0000
Message-ID: <44755.c411785028@nixpkgs.nixlore.dev>
In-Reply-To: <44755@nixpkgs.nixlore.dev>
References: <44755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44755#issuecomment-411785028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44755&attempt_id=097ca219-0b6c-4661-adaa-0e5f49482115)

The following builds were skipped because they don't evaluate on aarch64-linux: librealsense

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

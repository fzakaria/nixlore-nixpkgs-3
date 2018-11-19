From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groovy: 2.5.3 -> 2.5.4
Date: Mon, 19 Nov 2018 17:01:30 +0000
Message-ID: <50746.c439966244@nixpkgs.nixlore.dev>
In-Reply-To: <50746@nixpkgs.nixlore.dev>
References: <50746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50746#issuecomment-439966244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50746&attempt_id=88aa089f-bd92-4d36-805d-3294574800b2)

The following builds were skipped because they don't evaluate on aarch64-linux: groovy

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 0.25.2 -> 0.56.12
Date: Sun, 11 Nov 2018 17:36:54 +0000
Message-ID: <49685.c437689026@nixpkgs.nixlore.dev>
In-Reply-To: <49685@nixpkgs.nixlore.dev>
References: <49685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49685#issuecomment-437689026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49685&attempt_id=164e9c8e-a915-4509-b9a4-54bd9f584e7b)

The following builds were skipped because they don't evaluate on aarch64-linux: brave

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

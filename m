From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psc-package: 0.3.2-pre -> 0.3.2
Date: Thu, 05 Apr 2018 20:17:00 +0000
Message-ID: <38484.c379063080@nixpkgs.nixlore.dev>
In-Reply-To: <38484@nixpkgs.nixlore.dev>
References: <38484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38484#issuecomment-379063080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38484&attempt_id=254c73fd-a2d2-407a-b26d-e00aaa532989)

The following builds were skipped because they don't evaluate on aarch64-linux: psc-package

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

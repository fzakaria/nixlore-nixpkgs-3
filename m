From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uim: 1.8.6-20180501-git -> 1.8.8
Date: Mon, 11 Jun 2018 16:49:56 +0000
Message-ID: <41850.c396309952@nixpkgs.nixlore.dev>
In-Reply-To: <41850@nixpkgs.nixlore.dev>
References: <41850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41850#issuecomment-396309952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41850&attempt_id=a4d47a72-68e2-4ef9-8ce4-058955d88bfa)

The following builds were skipped because they don't evaluate on aarch64-linux: uim

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

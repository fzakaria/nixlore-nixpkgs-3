From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: 4.0.3 -> 4.1
Date: Sat, 31 Mar 2018 05:01:06 +0000
Message-ID: <38172.c377666446@nixpkgs.nixlore.dev>
In-Reply-To: <38172@nixpkgs.nixlore.dev>
References: <38172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38172#issuecomment-377666446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38172&attempt_id=0d0a377e-ae03-4bcd-a40d-d0553955e37b)

The following builds were skipped because they don't evaluate on aarch64-linux: swift

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

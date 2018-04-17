From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cockroachdb: 1.1.5 -> 2.0.0
Date: Tue, 17 Apr 2018 22:33:50 +0000
Message-ID: <38662.c382177485@nixpkgs.nixlore.dev>
In-Reply-To: <38662@nixpkgs.nixlore.dev>
References: <38662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38662#issuecomment-382177485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38662&attempt_id=51198b5a-9d69-40b5-b3b9-90b91e70a3ed)

The following builds were skipped because they don't evaluate on aarch64-linux: cockroachdb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

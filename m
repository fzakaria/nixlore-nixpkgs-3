From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: 1.0.80.474.gef6b503e-7 -> 1.0.88.353.g15c26ea1-14
Date: Fri, 31 Aug 2018 15:35:03 +0000
Message-ID: <45874.c417702252@nixpkgs.nixlore.dev>
In-Reply-To: <45874@nixpkgs.nixlore.dev>
References: <45874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45874#issuecomment-417702252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45874&attempt_id=f3cd8b2b-5730-4af6-83de-66d4d47ca2f7)

The following builds were skipped because they don't evaluate on x86_64-linux: spotify

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

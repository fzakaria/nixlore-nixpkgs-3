From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwigstudio2: 2.3.1 -> 2.3.2
Date: Sun, 22 Apr 2018 01:56:22 +0000
Message-ID: <39097.c383348425@nixpkgs.nixlore.dev>
In-Reply-To: <39097@nixpkgs.nixlore.dev>
References: <39097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39097#issuecomment-383348425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39097&attempt_id=e0f3bc87-d071-4455-8e00-ccc59c294c9e)

The following builds were skipped because they don't evaluate on aarch64-linux: bitwig-studio2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

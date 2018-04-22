From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwigstudio2: 2.3.1 -> 2.3.2
Date: Sun, 22 Apr 2018 01:56:20 +0000
Message-ID: <39097.c383348423@nixpkgs.nixlore.dev>
In-Reply-To: <39097@nixpkgs.nixlore.dev>
References: <39097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39097#issuecomment-383348423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39097&attempt_id=bffd5b27-625d-426b-a66c-058de28c4acf)

The following builds were skipped because they don't evaluate on x86_64-linux: bitwig-studio2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

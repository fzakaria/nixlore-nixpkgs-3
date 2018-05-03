From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-color: 2.10.1-1-c -> 2.11-c
Date: Thu, 03 May 2018 12:27:16 +0000
Message-ID: <39749.c386278447@nixpkgs.nixlore.dev>
In-Reply-To: <39749@nixpkgs.nixlore.dev>
References: <39749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39749#issuecomment-386278447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39749&attempt_id=b08c90de-cb0b-4745-9e40-ae9f43da6e43)

The following builds were skipped because they don't evaluate on aarch64-linux: i3lock-color

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

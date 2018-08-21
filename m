From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotty: 0.8.0 -> 0.9.0
Date: Tue, 21 Aug 2018 09:44:30 +0000
Message-ID: <45423.c414616489@nixpkgs.nixlore.dev>
In-Reply-To: <45423@nixpkgs.nixlore.dev>
References: <45423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45423#issuecomment-414616489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45423&attempt_id=a6e9761f-34ec-4ab0-a528-39e43b16505d)

The following builds were skipped because they don't evaluate on aarch64-linux: dotty

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

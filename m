From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.3.0 -> 1.3.10
Date: Mon, 19 Nov 2018 13:40:48 +0000
Message-ID: <50722.c439895992@nixpkgs.nixlore.dev>
In-Reply-To: <50722@nixpkgs.nixlore.dev>
References: <50722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50722#issuecomment-439895992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50722&attempt_id=cb22549f-e448-42ae-ad06-8fde4193fbdf)

The following builds were skipped because they don't evaluate on aarch64-linux: kotlin

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

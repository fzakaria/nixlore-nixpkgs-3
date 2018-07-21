From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlaplusToolbox: 1.5.6 -> 1.5.7
Date: Sat, 21 Jul 2018 15:52:59 +0000
Message-ID: <43899.c406805586@nixpkgs.nixlore.dev>
In-Reply-To: <43899@nixpkgs.nixlore.dev>
References: <43899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43899#issuecomment-406805586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43899&attempt_id=b035dbba-ddf4-4252-a439-0c39b8e9504e)

The following builds were skipped because they don't evaluate on aarch64-linux: tlaplusToolbox

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

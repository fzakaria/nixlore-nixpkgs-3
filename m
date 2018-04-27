From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwsyncandshare: init at 11.6.703
Date: Fri, 27 Apr 2018 08:57:56 +0000
Message-ID: <39085.c384909968@nixpkgs.nixlore.dev>
In-Reply-To: <39085@nixpkgs.nixlore.dev>
References: <39085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39085#issuecomment-384909968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39085&attempt_id=ac0e36ef-1ac7-4380-bab8-ce58324f602e)

The following builds were skipped because they don't evaluate on aarch64-linux: bwsyncandshare

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

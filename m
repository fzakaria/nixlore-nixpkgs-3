From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwsyncandshare: init at 11.6.703
Date: Tue, 17 Apr 2018 19:33:06 +0000
Message-ID: <39085.c382114289@nixpkgs.nixlore.dev>
In-Reply-To: <39085@nixpkgs.nixlore.dev>
References: <39085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39085#issuecomment-382114289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39085&attempt_id=8d721403-be52-4b6c-8024-4e48afb8551c)

The following builds were skipped because they don't evaluate on x86_64-linux: bwsyncandshare

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

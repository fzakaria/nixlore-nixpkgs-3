From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqldeveloper: 17.4.1.054.0712 -> 18.2.0.183.1748
Date: Tue, 07 Aug 2018 16:18:56 +0000
Message-ID: <44624.c411115416@nixpkgs.nixlore.dev>
In-Reply-To: <44624@nixpkgs.nixlore.dev>
References: <44624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44624#issuecomment-411115416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44624&attempt_id=3e1b8192-3548-4178-a699-dbd0d60763b3)

The following builds were skipped because they don't evaluate on x86_64-linux: sqldeveloper

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

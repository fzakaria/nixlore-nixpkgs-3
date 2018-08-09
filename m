From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masterpdfeditor: 4.3.89 -> 5.1.00
Date: Thu, 09 Aug 2018 15:38:09 +0000
Message-ID: <44821.c411801501@nixpkgs.nixlore.dev>
In-Reply-To: <44821@nixpkgs.nixlore.dev>
References: <44821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44821#issuecomment-411801501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44821&attempt_id=9a9df50e-5408-440b-a2af-36e7cf7f3618)

The following builds were skipped because they don't evaluate on aarch64-linux: masterpdfeditor

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

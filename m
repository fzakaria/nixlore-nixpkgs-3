From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvbrowser-bin: init at 4.0.1
Date: Wed, 27 Jun 2018 17:08:26 +0000
Message-ID: <42620.c400759541@nixpkgs.nixlore.dev>
In-Reply-To: <42620@nixpkgs.nixlore.dev>
References: <42620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42620#issuecomment-400759541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42620&attempt_id=7f6db33d-e7b7-4283-8dc6-6d05d9445d9e)

The following builds were skipped because they don't evaluate on aarch64-linux: tvbrowser-bin

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

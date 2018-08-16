From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] split2flac: init at 122
Date: Thu, 16 Aug 2018 00:54:12 +0000
Message-ID: <43634.c413386879@nixpkgs.nixlore.dev>
In-Reply-To: <43634@nixpkgs.nixlore.dev>
References: <43634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43634#issuecomment-413386879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43634&attempt_id=d8ce216b-1453-493b-aa98-98cf8c33f97f)

The following builds were skipped because they don't evaluate on aarch64-linux: mac, split2flac

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

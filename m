From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tambura: init at 1.0
Date: Mon, 08 Oct 2018 18:38:25 +0000
Message-ID: <47840.c427938016@nixpkgs.nixlore.dev>
In-Reply-To: <47840@nixpkgs.nixlore.dev>
References: <47840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47840#issuecomment-427938016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47840&attempt_id=be893a4d-4947-45cf-a37c-7a5b51a1d76f)

The following builds were skipped because they don't evaluate on aarch64-linux: tambura

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

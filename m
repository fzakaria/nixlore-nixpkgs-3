From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jd-gui: 0.3.5 -> 1.4.0
Date: Tue, 26 Jun 2018 19:49:39 +0000
Message-ID: <42623.c400440008@nixpkgs.nixlore.dev>
In-Reply-To: <42623@nixpkgs.nixlore.dev>
References: <42623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42623#issuecomment-400440008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42623&attempt_id=0e62ed33-a234-47b5-91a0-de46d8da3418)

The following builds were skipped because they don't evaluate on aarch64-linux: jd-gui

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sabnzbd: 2.3.2 -> 2.3.3
Date: Mon, 23 Apr 2018 16:22:04 +0000
Message-ID: <39374.c383635788@nixpkgs.nixlore.dev>
In-Reply-To: <39374@nixpkgs.nixlore.dev>
References: <39374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39374#issuecomment-383635788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39374&attempt_id=a59feb9c-a768-48bc-9be5-fe3238b7cf8c)

The following builds were skipped because they don't evaluate on aarch64-linux: sabnzbd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

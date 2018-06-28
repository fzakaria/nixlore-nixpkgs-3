From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marp: 0.0.12 -> 0.0.13
Date: Thu, 28 Jun 2018 01:07:17 +0000
Message-ID: <42690.c400878364@nixpkgs.nixlore.dev>
In-Reply-To: <42690@nixpkgs.nixlore.dev>
References: <42690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42690#issuecomment-400878364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42690&attempt_id=80cb80d9-5ada-4fcc-a9a0-9f9c748d2783)

The following builds were skipped because they don't evaluate on aarch64-linux: marp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

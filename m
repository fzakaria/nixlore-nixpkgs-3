From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt-glib: 1.0.0 -> 2.0.0
Date: Sun, 14 Oct 2018 12:19:37 +0000
Message-ID: <48394.c429621866@nixpkgs.nixlore.dev>
In-Reply-To: <48394@nixpkgs.nixlore.dev>
References: <48394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48394#issuecomment-429621866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48394&attempt_id=05639dde-7247-44a8-aa4e-42a708636883)

The following builds were skipped because they don't evaluate on x86_64-darwin: libvirt-glib

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

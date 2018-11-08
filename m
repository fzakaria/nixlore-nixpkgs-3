From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission-remote-gtk: 1.3.1 -> 1.4.0
Date: Thu, 08 Nov 2018 19:14:59 +0000
Message-ID: <49931.c437121254@nixpkgs.nixlore.dev>
In-Reply-To: <49931@nixpkgs.nixlore.dev>
References: <49931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49931#issuecomment-437121254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49931&attempt_id=1f84f6e2-ea7c-4f19-9ab6-1778bc4830be)

The following builds were skipped because they don't evaluate on x86_64-darwin: transmission-remote-gtk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

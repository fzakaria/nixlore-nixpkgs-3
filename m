From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-qt-dbus-factory: 1.0.4 -> 1.0.5
Date: Sat, 10 Nov 2018 09:28:34 +0000
Message-ID: <50148.c437570839@nixpkgs.nixlore.dev>
In-Reply-To: <50148@nixpkgs.nixlore.dev>
References: <50148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50148#issuecomment-437570839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50148&attempt_id=a28c1398-a8c6-49e4-a018-c98f74fcf113)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.dde-qt-dbus-factory

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

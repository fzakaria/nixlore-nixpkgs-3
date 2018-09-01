From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dde-qt-dbus-factory: init at 1.0.4
Date: Sat, 01 Sep 2018 11:40:38 +0000
Message-ID: <45900.c417853664@nixpkgs.nixlore.dev>
In-Reply-To: <45900@nixpkgs.nixlore.dev>
References: <45900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45900#issuecomment-417853664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45900&attempt_id=14758465-d674-4e6a-b6c8-63088781e39a)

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

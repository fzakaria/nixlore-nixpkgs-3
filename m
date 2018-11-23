From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urweb: 20170720 -> 20180616
Date: Fri, 23 Nov 2018 11:02:15 +0000
Message-ID: <50944.c441212168@nixpkgs.nixlore.dev>
In-Reply-To: <50944@nixpkgs.nixlore.dev>
References: <50944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50944#issuecomment-441212168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50944&attempt_id=b57b46af-a2e8-48e4-9b36-54fba0ea8342)

The following builds were skipped because they don't evaluate on aarch64-linux: urweb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.libopenshot: 0.2.1 -> 0.2.2
Date: Sun, 14 Oct 2018 14:29:57 +0000
Message-ID: <48410.c429631024@nixpkgs.nixlore.dev>
In-Reply-To: <48410@nixpkgs.nixlore.dev>
References: <48410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48410#issuecomment-429631024
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48410&attempt_id=5a8b5a32-d142-4f46-aac2-62eaa7f4e6c5)

The following builds were skipped because they don't evaluate on x86_64-darwin: libsForQt5.libopenshot

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

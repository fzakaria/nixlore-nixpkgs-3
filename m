From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] springLobby: 0.264 -> 0.267
Date: Thu, 20 Sep 2018 10:03:40 +0000
Message-ID: <46948.c423123493@nixpkgs.nixlore.dev>
In-Reply-To: <46948@nixpkgs.nixlore.dev>
References: <46948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46948#issuecomment-423123493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46948&attempt_id=f424b54f-73a5-4aa5-b3d5-7166c46e1ef9)

The following builds were skipped because they don't evaluate on x86_64-darwin: springLobby

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

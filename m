From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davfs2: 1.5.3 -> 1.5.4
Date: Sun, 18 Nov 2018 04:50:58 +0000
Message-ID: <50540.c439667679@nixpkgs.nixlore.dev>
In-Reply-To: <50540@nixpkgs.nixlore.dev>
References: <50540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50540#issuecomment-439667679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50540&attempt_id=b58335fa-1237-4005-b0b0-96d693165e0d)

The following builds were skipped because they don't evaluate on x86_64-darwin: davfs2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

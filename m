From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.gui: 0.25.0 -> 0.26.2
Date: Sun, 25 Mar 2018 21:42:49 +0000
Message-ID: <37800.c376005999@nixpkgs.nixlore.dev>
In-Reply-To: <37800@nixpkgs.nixlore.dev>
References: <37800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37800#issuecomment-376005999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37800&attempt_id=bb50c623-129e-4021-98ee-d89f9fc590f4)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnustep.gui

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

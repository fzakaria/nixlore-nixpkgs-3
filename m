From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znapzend: 0.17.0 -> 0.18.0
Date: Tue, 17 Apr 2018 01:22:15 +0000
Message-ID: <39029.c381799369@nixpkgs.nixlore.dev>
In-Reply-To: <39029@nixpkgs.nixlore.dev>
References: <39029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39029#issuecomment-381799369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39029&attempt_id=3a6cb67a-680f-4cf7-b2c6-b200ea7e4549)

The following builds were skipped because they don't evaluate on x86_64-darwin: znapzend

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

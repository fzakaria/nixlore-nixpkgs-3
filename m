From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashplayer: 29.0.0.140 -> 29.0.0.171
Date: Tue, 08 May 2018 21:00:40 +0000
Message-ID: <40173.c387540887@nixpkgs.nixlore.dev>
In-Reply-To: <40173@nixpkgs.nixlore.dev>
References: <40173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40173#issuecomment-387540887
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40173&attempt_id=b4a25f88-10e5-4c23-845b-deb4f9d81d2d)

The following builds were skipped because they don't evaluate on x86_64-linux: flashplayer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

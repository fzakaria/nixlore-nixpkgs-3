From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2018.11 -> 1.2018.12
Date: Tue, 23 Oct 2018 22:04:40 +0000
Message-ID: <48923.c432438750@nixpkgs.nixlore.dev>
In-Reply-To: <48923@nixpkgs.nixlore.dev>
References: <48923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48923#issuecomment-432438750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48923&attempt_id=f1aba75d-a018-479a-a2e4-15a59ddba164)

The following builds were skipped because they don't evaluate on aarch64-linux: plantuml

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 2.1.1337.47-1 -> 2.1.1337.51-1
Date: Tue, 27 Nov 2018 17:18:21 +0000
Message-ID: <51124.c442142542@nixpkgs.nixlore.dev>
In-Reply-To: <51124@nixpkgs.nixlore.dev>
References: <51124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51124#issuecomment-442142542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51124&attempt_id=bb902dc5-d6d0-451e-bdca-283822c6cbba)

The following builds were skipped because they don't evaluate on x86_64-linux: vivaldi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

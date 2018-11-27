From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 2.1.1337.47-1 -> 2.1.1337.51-1
Date: Tue, 27 Nov 2018 17:14:45 +0000
Message-ID: <51124.c442141207@nixpkgs.nixlore.dev>
In-Reply-To: <51124@nixpkgs.nixlore.dev>
References: <51124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51124#issuecomment-442141207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51124&attempt_id=a1d6a9ac-859a-45c6-9a85-b8635391c9c3)

The following builds were skipped because they don't evaluate on x86_64-darwin: vivaldi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

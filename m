From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apktool: 2.3.3 -> 2.3.4
Date: Tue, 25 Sep 2018 15:26:40 +0000
Message-ID: <47337.c424389583@nixpkgs.nixlore.dev>
In-Reply-To: <47337@nixpkgs.nixlore.dev>
References: <47337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47337#issuecomment-424389583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47337&attempt_id=36c3c84d-af09-4248-8df0-1b79d7dbe865)

The following builds were skipped because they don't evaluate on aarch64-linux: apktool

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

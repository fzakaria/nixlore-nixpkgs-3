From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch-bower: 2017-09-27 -> 0.8.1
Date: Sat, 29 Sep 2018 06:12:37 +0000
Message-ID: <47510.c425619602@nixpkgs.nixlore.dev>
In-Reply-To: <47510@nixpkgs.nixlore.dev>
References: <47510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47510#issuecomment-425619602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47510&attempt_id=9cdcda3d-08bb-4481-ab4f-1d0d01ca3b50)

The following builds were skipped because they don't evaluate on aarch64-linux: notmuch-bower

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

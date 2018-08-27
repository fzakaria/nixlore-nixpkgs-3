From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat-matrix-bridge: 2018-01-10 -> 2018-05-29
Date: Mon, 27 Aug 2018 08:39:23 +0000
Message-ID: <45667.c416157086@nixpkgs.nixlore.dev>
In-Reply-To: <45667@nixpkgs.nixlore.dev>
References: <45667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45667#issuecomment-416157086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45667&attempt_id=c4df953d-b495-4d91-90b5-117b7ff276a2)

The following builds were skipped because they don't evaluate on x86_64-darwin: weechat-matrix-bridge

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.libopenshot-audio: 0.1.5 -> 0.1.6
Date: Wed, 04 Jul 2018 05:27:19 +0000
Message-ID: <42985.c402367094@nixpkgs.nixlore.dev>
In-Reply-To: <42985@nixpkgs.nixlore.dev>
References: <42985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42985#issuecomment-402367094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42985&attempt_id=0d3f6e80-9dfc-4f66-9cd4-4dc772c9d7fc)

The following builds were skipped because they don't evaluate on x86_64-darwin: libsForQt5.libopenshot-audio

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

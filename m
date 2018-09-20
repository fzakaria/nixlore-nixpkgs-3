From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.libopenshot-audio: 0.1.6 -> 0.1.7
Date: Thu, 20 Sep 2018 18:37:39 +0000
Message-ID: <47028.c423289121@nixpkgs.nixlore.dev>
In-Reply-To: <47028@nixpkgs.nixlore.dev>
References: <47028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47028#issuecomment-423289121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47028&attempt_id=b3c5f8a0-1acb-4c0a-b72e-444268f1b5b8)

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

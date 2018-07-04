From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.libopenshot: 0.1.9 -> 0.2.0
Date: Wed, 04 Jul 2018 05:44:02 +0000
Message-ID: <42990.c402369587@nixpkgs.nixlore.dev>
In-Reply-To: <42990@nixpkgs.nixlore.dev>
References: <42990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42990#issuecomment-402369587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42990&attempt_id=49387bc8-dc4d-49a3-ab53-c846c744ec39)

The following builds were skipped because they don't evaluate on x86_64-darwin: libsForQt5.libopenshot

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

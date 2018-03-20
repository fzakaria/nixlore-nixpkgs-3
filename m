From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.libopenshot-audio: 0.1.4 -> 0.1.5
Date: Tue, 20 Mar 2018 19:16:11 +0000
Message-ID: <37480.c374722690@nixpkgs.nixlore.dev>
In-Reply-To: <37480@nixpkgs.nixlore.dev>
References: <37480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37480#issuecomment-374722690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37480&attempt_id=fe155bb0-47c9-455d-86f4-f7bcfeb60091)

The following builds were skipped because they don't evaluate on x86_64-darwin: libsForQt5.libopenshot-audio

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

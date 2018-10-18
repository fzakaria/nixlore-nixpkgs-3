From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libinput-gestures: 2.33 -> 2.38, fixup
Date: Thu, 18 Oct 2018 22:00:17 +0000
Message-ID: <48686.c431178732@nixpkgs.nixlore.dev>
In-Reply-To: <48686@nixpkgs.nixlore.dev>
References: <48686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48686#issuecomment-431178732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48686&attempt_id=652a2449-145b-4314-8b04-287a314fec45)

The following builds were skipped because they don't evaluate on x86_64-darwin: libinput-gestures

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

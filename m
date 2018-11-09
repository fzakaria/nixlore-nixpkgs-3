From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput-gestures: 2.38 -> 2.39
Date: Fri, 09 Nov 2018 20:11:06 +0000
Message-ID: <50062.c437481101@nixpkgs.nixlore.dev>
In-Reply-To: <50062@nixpkgs.nixlore.dev>
References: <50062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50062#issuecomment-437481101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50062&attempt_id=67c7f98b-b32b-4144-8576-2bf6d7c8daa6)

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

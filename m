From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplescreenrecorder: 0.3.10 -> 0.3.11
Date: Wed, 23 May 2018 02:19:19 +0000
Message-ID: <40951.c391199045@nixpkgs.nixlore.dev>
In-Reply-To: <40951@nixpkgs.nixlore.dev>
References: <40951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40951#issuecomment-391199045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40951&attempt_id=61414f80-fb53-46c8-a52f-b4132fc77c86)

The following builds were skipped because they don't evaluate on x86_64-darwin: simplescreenrecorder

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

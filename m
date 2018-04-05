From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add application metadata and man page to share
Date: Thu, 05 Apr 2018 20:58:14 +0000
Message-ID: <38444.c379074517@nixpkgs.nixlore.dev>
In-Reply-To: <38444@nixpkgs.nixlore.dev>
References: <38444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38444#issuecomment-379074517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38444&attempt_id=240d2f9e-ab53-4013-b39b-f1b6d568ed52)

The following builds were skipped because they don't evaluate on x86_64-darwin: godot

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

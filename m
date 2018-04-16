From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy-iris: 3.14.2 -> 3.16.3
Date: Mon, 16 Apr 2018 19:15:50 +0000
Message-ID: <39011.c381717612@nixpkgs.nixlore.dev>
In-Reply-To: <39011@nixpkgs.nixlore.dev>
References: <39011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39011#issuecomment-381717612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39011&attempt_id=20b0ea07-4d21-4a4c-945b-09e8644e78d1)

The following builds were skipped because they don't evaluate on x86_64-darwin: mopidy-iris

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgringotts: 1.1.2 -> 1.2.1
Date: Thu, 29 Mar 2018 22:28:44 +0000
Message-ID: <38082.c377391899@nixpkgs.nixlore.dev>
In-Reply-To: <38082@nixpkgs.nixlore.dev>
References: <38082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38082#issuecomment-377391899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38082&attempt_id=428048a6-fbeb-422b-87b8-e3765ac764b1)

The following builds were skipped because they don't evaluate on x86_64-darwin: libgringotts

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

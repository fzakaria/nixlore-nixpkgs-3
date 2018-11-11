From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] atlas: remove
Date: Sun, 11 Nov 2018 01:35:09 +0000
Message-ID: <49776.c437636095@nixpkgs.nixlore.dev>
In-Reply-To: <49776@nixpkgs.nixlore.dev>
References: <49776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49776#issuecomment-437636095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49776&attempt_id=14236ebd-fe80-425a-90a3-de5c19ebba71)

Attempted: liblapack

The following builds were skipped because they don't evaluate on x86_64-darwin: colpack, scalapack, shogun

Partial log (click to expand)
```
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/d4qsxly2syvlji6likwl53yxb1b6j5bw-liblapack-3.8.0
```

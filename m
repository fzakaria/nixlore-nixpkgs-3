From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bowtie2: 2.3.4.1 -> 2.3.4.2
Date: Tue, 21 Aug 2018 17:26:42 +0000
Message-ID: <45263.c414755388@nixpkgs.nixlore.dev>
In-Reply-To: <45263@nixpkgs.nixlore.dev>
References: <45263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45263#issuecomment-414755388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45263&attempt_id=f027a370-3cba-4b2e-9059-8c687c384e59)

The following builds were skipped because they don't evaluate on aarch64-linux: bowtie2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

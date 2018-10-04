From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bowtie2: 2.3.4.2 -> 2.3.4.3
Date: Thu, 04 Oct 2018 05:02:58 +0000
Message-ID: <47845.c426886266@nixpkgs.nixlore.dev>
In-Reply-To: <47845@nixpkgs.nixlore.dev>
References: <47845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47845#issuecomment-426886266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47845&attempt_id=1695d142-2f64-4d6a-8dbd-4e62149d7237)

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

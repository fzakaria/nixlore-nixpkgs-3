From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: 2.0.3 -> 2.0.4
Date: Sat, 31 Mar 2018 04:18:00 +0000
Message-ID: <38167.c377664641@nixpkgs.nixlore.dev>
In-Reply-To: <38167@nixpkgs.nixlore.dev>
References: <38167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38167#issuecomment-377664641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38167&attempt_id=6988d3c3-6b46-479e-9d56-c7841d8d5b82)

The following builds were skipped because they don't evaluate on x86_64-darwin: pgroonga

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

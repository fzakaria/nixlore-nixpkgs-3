From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: 0.28 -> 0.29
Date: Sat, 31 Mar 2018 12:26:03 +0000
Message-ID: <38212.c377689519@nixpkgs.nixlore.dev>
In-Reply-To: <38212@nixpkgs.nixlore.dev>
References: <38212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38212#issuecomment-377689519
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38212&attempt_id=b2a4dfcf-af91-47f8-99cf-0d321a70c3d5)

The following builds were skipped because they don't evaluate on x86_64-darwin: libwacom

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

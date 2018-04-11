From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmiutil: 3.0.8 -> 3.0.9
Date: Wed, 11 Apr 2018 04:47:18 +0000
Message-ID: <38720.c380325894@nixpkgs.nixlore.dev>
In-Reply-To: <38720@nixpkgs.nixlore.dev>
References: <38720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38720#issuecomment-380325894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38720&attempt_id=cc8b1ba2-f2e3-4901-8cc9-d445e4d3adb5)

The following builds were skipped because they don't evaluate on x86_64-darwin: ipmiutil

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

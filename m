From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 20180129 -> 20180527
Date: Sun, 08 Jul 2018 06:32:52 +0000
Message-ID: <43188.c403266040@nixpkgs.nixlore.dev>
In-Reply-To: <43188@nixpkgs.nixlore.dev>
References: <43188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43188#issuecomment-403266040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43188&attempt_id=a6d6b90d-ef32-4bf1-9ff9-bf82092dbfcc)

The following builds were skipped because they don't evaluate on x86_64-darwin: libdwarf

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

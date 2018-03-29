From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spideraok: 7.0.1 -> 7.1.0
Date: Thu, 29 Mar 2018 08:40:51 +0000
Message-ID: <37873.c377165481@nixpkgs.nixlore.dev>
In-Reply-To: <37873@nixpkgs.nixlore.dev>
References: <37873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37873#issuecomment-377165481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37873&attempt_id=4bf09b12-d34e-4c7b-9bdb-0b62c23824da)

The following builds were skipped because they don't evaluate on x86_64-linux: spideroak

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

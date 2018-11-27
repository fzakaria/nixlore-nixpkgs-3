From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avldrums.lv2: 0.3.0 -> 0.3.1
Date: Tue, 27 Nov 2018 22:24:37 +0000
Message-ID: <51127.c442241135@nixpkgs.nixlore.dev>
In-Reply-To: <51127@nixpkgs.nixlore.dev>
References: <51127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51127#issuecomment-442241135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51127&attempt_id=d801a227-113e-44e6-aa33-78d64fea8f83)

The following builds were skipped because they don't evaluate on x86_64-darwin: avldrums-lv2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

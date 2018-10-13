From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-ergo: 1.30->2.2.0, ocplib-simplex: 0.3->0.4
Date: Sat, 13 Oct 2018 15:08:34 +0000
Message-ID: <48175.c429549416@nixpkgs.nixlore.dev>
In-Reply-To: <48175@nixpkgs.nixlore.dev>
References: <48175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48175#issuecomment-429549416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48175&attempt_id=3d4c234d-981a-46f4-a9a7-c6b88c752d75)

The following builds were skipped because they don't evaluate on aarch64-linux: alt-ergo

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

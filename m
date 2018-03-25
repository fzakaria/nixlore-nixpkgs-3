From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 2.79a -> 2.79b
Date: Sun, 25 Mar 2018 18:53:26 +0000
Message-ID: <37782.c375994018@nixpkgs.nixlore.dev>
In-Reply-To: <37782@nixpkgs.nixlore.dev>
References: <37782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37782#issuecomment-375994018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37782&attempt_id=ce6db8cf-459c-489e-bf84-6cc217b235e7)

The following builds were skipped because they don't evaluate on aarch64-linux: blender

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

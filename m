From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: 2.2.2 -> 2.3.2
Date: Mon, 23 Apr 2018 16:54:36 +0000
Message-ID: <36437.c383646099@nixpkgs.nixlore.dev>
In-Reply-To: <36437@nixpkgs.nixlore.dev>
References: <36437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36437#issuecomment-383646099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36437&attempt_id=dcb31786-4fe6-4c2d-bb7f-b499e4a6f718)

The following builds were skipped because they don't evaluate on x86_64-darwin: fflas-ffpack

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

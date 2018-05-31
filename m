From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galen: 2.3.6 -> 2.3.7
Date: Thu, 31 May 2018 03:16:18 +0000
Message-ID: <41296.c393388523@nixpkgs.nixlore.dev>
In-Reply-To: <41296@nixpkgs.nixlore.dev>
References: <41296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41296#issuecomment-393388523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41296&attempt_id=55334ed4-a3f5-4ab6-b15a-cefee43ff0ee)

The following builds were skipped because they don't evaluate on aarch64-linux: galen

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

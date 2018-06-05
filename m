From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thermald: 1.7.1 -> 1.7.2
Date: Tue, 05 Jun 2018 23:03:57 +0000
Message-ID: <41512.c394887868@nixpkgs.nixlore.dev>
In-Reply-To: <41512@nixpkgs.nixlore.dev>
References: <41512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41512#issuecomment-394887868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41512&attempt_id=def521be-d573-442c-99a6-5fdb95268414)

The following builds were skipped because they don't evaluate on aarch64-linux: thermald

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

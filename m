From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Even more android fixes
Date: Mon, 25 Jun 2018 03:31:34 +0000
Message-ID: <42412.c399820875@nixpkgs.nixlore.dev>
In-Reply-To: <42412@nixpkgs.nixlore.dev>
References: <42412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42412#issuecomment-399820875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42412&attempt_id=7150e999-be96-41de-a6e9-3c642e807919)

Attempted: libiconv

The following builds were skipped because they don't evaluate on aarch64-linux: ghc

Partial log (click to expand)
```

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/yhv02gycgbl4zrvpa8kjgxl7b1wh8c2x-glibc-iconv-2.27
copying path '/nix/store/yhv02gycgbl4zrvpa8kjgxl7b1wh8c2x-glibc-iconv-2.27' from 'https://cache.nixos.org'...
/nix/store/yhv02gycgbl4zrvpa8kjgxl7b1wh8c2x-glibc-iconv-2.27
```

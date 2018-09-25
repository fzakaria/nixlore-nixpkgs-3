From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoPatchelfHook: do not patch statically linked files
Date: Tue, 25 Sep 2018 03:35:30 +0000
Message-ID: <47222.c424196789@nixpkgs.nixlore.dev>
In-Reply-To: <47222@nixpkgs.nixlore.dev>
References: <47222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47222#issuecomment-424196789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47222&attempt_id=72c96d38-1eaf-4f7a-86ff-89de70ead544)

Attempted: autoPatchelfHook

The following builds were skipped because they don't evaluate on x86_64-darwin: elasticsearch

Partial log (click to expand)
```

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


these derivations will be built:
  /nix/store/lmd30g0rb0d8sqs3lrm14drxdndzpakz-auto-patchelf-hook.drv
building '/nix/store/lmd30g0rb0d8sqs3lrm14drxdndzpakz-auto-patchelf-hook.drv'...
/nix/store/6gwnwpm2nv20f3qk3ggl303g7sdmgamb-auto-patchelf-hook
```

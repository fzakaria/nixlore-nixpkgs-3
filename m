From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoPatchelfHook: do not patch statically linked files
Date: Tue, 25 Sep 2018 03:35:33 +0000
Message-ID: <47222.c424196795@nixpkgs.nixlore.dev>
In-Reply-To: <47222@nixpkgs.nixlore.dev>
References: <47222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47222#issuecomment-424196795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47222&attempt_id=6803e698-c0d2-4f43-b2f7-fbc04db8f5ea)

Attempted: autoPatchelfHook

The following builds were skipped because they don't evaluate on x86_64-linux: elasticsearch

Partial log (click to expand)
```

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


these derivations will be built:
  /nix/store/fxma5s49jsf2qx5gn24a5l2m2xw4c89f-auto-patchelf-hook.drv
building '/nix/store/fxma5s49jsf2qx5gn24a5l2m2xw4c89f-auto-patchelf-hook.drv'...
/nix/store/060grijg3f2icl963b5dkrxyw68n460l-auto-patchelf-hook
```

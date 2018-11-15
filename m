From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc, ghc: disable PIE hardening when enabled by default (musl for now :))
Date: Thu, 15 Nov 2018 20:32:33 +0000
Message-ID: <50426.c439180243@nixpkgs.nixlore.dev>
In-Reply-To: <50426@nixpkgs.nixlore.dev>
References: <50426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50426#issuecomment-439180243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50426&attempt_id=9c6943b9-c5ea-43ef-aed8-f75916e825c7)

Attempted: ghc

The following builds were skipped because they don't evaluate on x86_64-darwin: glibc

Partial log (click to expand)
```
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


these paths will be fetched (115.65 MiB download, 1288.21 MiB unpacked):
  /nix/store/dxljd69cp3m5cgfl53h0fjbq202m0fm7-ghc-8.4.4
  /nix/store/hyfz6w4rnw2562il2hx9niv1vjlnbsc8-ghc-8.4.4-doc
copying path '/nix/store/hyfz6w4rnw2562il2hx9niv1vjlnbsc8-ghc-8.4.4-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/dxljd69cp3m5cgfl53h0fjbq202m0fm7-ghc-8.4.4' from 'https://cache.nixos.org'...
/nix/store/dxljd69cp3m5cgfl53h0fjbq202m0fm7-ghc-8.4.4
```

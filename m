From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Tue, 02 Oct 2018 19:38:13 +0000
Message-ID: <47678.c426403236@nixpkgs.nixlore.dev>
In-Reply-To: <47678@nixpkgs.nixlore.dev>
References: <47678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678#issuecomment-426403236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47678&attempt_id=e6e03dc4-60b6-481c-89b5-5d297a7a27b4)

Attempted: coreutils, krb5, patch

The following builds were skipped because they don't evaluate on aarch64-linux: darwin.hfs, darwin.xnu

Partial log (click to expand)
```
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


these paths will be fetched (0.84 MiB download, 3.07 MiB unpacked):
  /nix/store/nl80wx84gd0pl427niwgf47g580ywggv-krb5-1.15.2
copying path '/nix/store/nl80wx84gd0pl427niwgf47g580ywggv-krb5-1.15.2' from 'https://cache.nixos.org'...
/nix/store/8z916jw6wslyy089hr0s8mr0x75gjaxg-coreutils-8.30
/nix/store/nl80wx84gd0pl427niwgf47g580ywggv-krb5-1.15.2
/nix/store/a8ss5b93lpayri92gpzcnzxdbgqikdkn-patch-2.7.6
```

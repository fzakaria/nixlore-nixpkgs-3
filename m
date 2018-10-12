From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: 2.0.15 -> 2.0.17, add NixOS module
Date: Fri, 12 Oct 2018 21:56:40 +0000
Message-ID: <48289.c429473849@nixpkgs.nixlore.dev>
In-Reply-To: <48289@nixpkgs.nixlore.dev>
References: <48289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48289#issuecomment-429473849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48289&attempt_id=2a88d9b0-7b7f-4fb6-b456-1b62c2547f78)

Attempted: dnscrypt-proxy2, json-to-toml

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p320bl3vql0lpngprisvl8rzqdpryyjb-dnscrypt-proxy-2.0.17-bin
shrinking /nix/store/p320bl3vql0lpngprisvl8rzqdpryyjb-dnscrypt-proxy-2.0.17-bin/bin/dnscrypt-proxy
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p320bl3vql0lpngprisvl8rzqdpryyjb-dnscrypt-proxy-2.0.17-bin/bin
patching script interpreter paths in /nix/store/p320bl3vql0lpngprisvl8rzqdpryyjb-dnscrypt-proxy-2.0.17-bin
checking for references to /build in /nix/store/p320bl3vql0lpngprisvl8rzqdpryyjb-dnscrypt-proxy-2.0.17-bin...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/p320bl3vql0lpngprisvl8rzqdpryyjb-dnscrypt-proxy-2.0.17-bin
/nix/store/l595f8fqv7bpln34f8qvc0w16bw8r6cb-json-to-toml-20181012.210909-bin
```

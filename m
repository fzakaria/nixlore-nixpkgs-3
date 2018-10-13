From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: 2.0.15 -> 2.0.17, add NixOS module
Date: Sat, 13 Oct 2018 01:33:22 +0000
Message-ID: <48289.c429500730@nixpkgs.nixlore.dev>
In-Reply-To: <48289@nixpkgs.nixlore.dev>
References: <48289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48289#issuecomment-429500730
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48289&attempt_id=72e1c532-df21-4675-a9a7-f11184ca7541)

Attempted: dnscrypt-proxy2

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p320bl3vql0lpngprisvl8rzqdpryyjb-dnscrypt-proxy-2.0.17-bin
shrinking /nix/store/p320bl3vql0lpngprisvl8rzqdpryyjb-dnscrypt-proxy-2.0.17-bin/bin/dnscrypt-proxy
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p320bl3vql0lpngprisvl8rzqdpryyjb-dnscrypt-proxy-2.0.17-bin/bin
patching script interpreter paths in /nix/store/p320bl3vql0lpngprisvl8rzqdpryyjb-dnscrypt-proxy-2.0.17-bin
checking for references to /build in /nix/store/p320bl3vql0lpngprisvl8rzqdpryyjb-dnscrypt-proxy-2.0.17-bin...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/p320bl3vql0lpngprisvl8rzqdpryyjb-dnscrypt-proxy-2.0.17-bin
```

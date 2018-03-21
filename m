From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager_strongswan: 1.4.1 -> 1.4.3
Date: Wed, 21 Mar 2018 03:05:16 +0000
Message-ID: <37521.c374822346@nixpkgs.nixlore.dev>
In-Reply-To: <37521@nixpkgs.nixlore.dev>
References: <37521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37521#issuecomment-374822346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37521&attempt_id=99a0ba9f-8531-4b42-8a48-091be1188593)

Attempted: networkmanager_strongswan

Partial log (click to expand)
```
/nix/store/y2jkp10za0xpb7slalbfp3qyh9sgls70-NetworkManager-strongswan-1.4.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y2jkp10za0xpb7slalbfp3qyh9sgls70-NetworkManager-strongswan-1.4.3
shrinking /nix/store/y2jkp10za0xpb7slalbfp3qyh9sgls70-NetworkManager-strongswan-1.4.3/libexec/nm-strongswan-auth-dialog
shrinking /nix/store/y2jkp10za0xpb7slalbfp3qyh9sgls70-NetworkManager-strongswan-1.4.3/lib/NetworkManager/libnm-vpn-plugin-strongswan.so
shrinking /nix/store/y2jkp10za0xpb7slalbfp3qyh9sgls70-NetworkManager-strongswan-1.4.3/lib/NetworkManager/libnm-strongswan-properties.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y2jkp10za0xpb7slalbfp3qyh9sgls70-NetworkManager-strongswan-1.4.3/lib  /nix/store/y2jkp10za0xpb7slalbfp3qyh9sgls70-NetworkManager-strongswan-1.4.3/libexec
patching script interpreter paths in /nix/store/y2jkp10za0xpb7slalbfp3qyh9sgls70-NetworkManager-strongswan-1.4.3
checking for references to /tmp/nix-build-NetworkManager-strongswan-1.4.3.drv-0 in /nix/store/y2jkp10za0xpb7slalbfp3qyh9sgls70-NetworkManager-strongswan-1.4.3...
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig: 2.6.3 -> 2.6.4
Date: Fri, 13 Jul 2018 00:57:56 +0000
Message-ID: <43446.c404694104@nixpkgs.nixlore.dev>
In-Reply-To: <43446@nixpkgs.nixlore.dev>
References: <43446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43446#issuecomment-404694104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43446&attempt_id=9d4b6d9d-6c48-45fe-ac74-c6883e9c892e)

Attempted: xmrig

Partial log (click to expand)
```
install: creating directory '/nix/store/iq36gx7f9vqr9w8f3a25k5cxxa1dcwg7-xmrig-2.6.4/bin'
'xmrig' -> '/nix/store/iq36gx7f9vqr9w8f3a25k5cxxa1dcwg7-xmrig-2.6.4/bin/xmrig'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iq36gx7f9vqr9w8f3a25k5cxxa1dcwg7-xmrig-2.6.4
shrinking /nix/store/iq36gx7f9vqr9w8f3a25k5cxxa1dcwg7-xmrig-2.6.4/bin/xmrig
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iq36gx7f9vqr9w8f3a25k5cxxa1dcwg7-xmrig-2.6.4/bin 
patching script interpreter paths in /nix/store/iq36gx7f9vqr9w8f3a25k5cxxa1dcwg7-xmrig-2.6.4
checking for references to /tmp/nix-build-xmrig-2.6.4.drv-0 in /nix/store/iq36gx7f9vqr9w8f3a25k5cxxa1dcwg7-xmrig-2.6.4...
/nix/store/iq36gx7f9vqr9w8f3a25k5cxxa1dcwg7-xmrig-2.6.4
```

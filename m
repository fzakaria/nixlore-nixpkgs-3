From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.1-P2 -> 9.12.2
Date: Tue, 17 Jul 2018 02:31:26 +0000
Message-ID: <43648.c405439948@nixpkgs.nixlore.dev>
In-Reply-To: <43648@nixpkgs.nixlore.dev>
References: <43648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43648#issuecomment-405439948
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43648&attempt_id=c6c59015-849d-448b-9126-fcab2e685da5)

Attempted: bind, dnsutils

Partial log (click to expand)
```
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bi5x7ha5lrwa2affvb5z0m5610hdw0aw-bind-9.12.2-dnsutils/bin 
patching script interpreter paths in /nix/store/bi5x7ha5lrwa2affvb5z0m5610hdw0aw-bind-9.12.2-dnsutils
checking for references to /tmp/nix-build-bind-9.12.2.drv-0 in /nix/store/bi5x7ha5lrwa2affvb5z0m5610hdw0aw-bind-9.12.2-dnsutils...
shrinking RPATHs of ELF executables and libraries in /nix/store/7plc93b8ghnx995mwyhqn87pg9f6hhgs-bind-9.12.2-host
shrinking /nix/store/7plc93b8ghnx995mwyhqn87pg9f6hhgs-bind-9.12.2-host/bin/host
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7plc93b8ghnx995mwyhqn87pg9f6hhgs-bind-9.12.2-host/bin 
patching script interpreter paths in /nix/store/7plc93b8ghnx995mwyhqn87pg9f6hhgs-bind-9.12.2-host
checking for references to /tmp/nix-build-bind-9.12.2.drv-0 in /nix/store/7plc93b8ghnx995mwyhqn87pg9f6hhgs-bind-9.12.2-host...
```

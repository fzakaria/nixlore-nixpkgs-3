From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helm: build from source
Date: Wed, 10 Oct 2018 10:40:57 +0000
Message-ID: <48092.c428525320@nixpkgs.nixlore.dev>
In-Reply-To: <48092@nixpkgs.nixlore.dev>
References: <48092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48092#issuecomment-428525320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48092&attempt_id=6de002a5-c1ac-4f70-b383-dce0a2bfe8b0)

Attempted: kubernetes-helm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hkz5zf0xwf04rpnb306ypywic9ajxj05-helm-2.11.0-bin
shrinking /nix/store/hkz5zf0xwf04rpnb306ypywic9ajxj05-helm-2.11.0-bin/bin/tiller
shrinking /nix/store/hkz5zf0xwf04rpnb306ypywic9ajxj05-helm-2.11.0-bin/bin/rudder
shrinking /nix/store/hkz5zf0xwf04rpnb306ypywic9ajxj05-helm-2.11.0-bin/bin/helm
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hkz5zf0xwf04rpnb306ypywic9ajxj05-helm-2.11.0-bin/bin
patching script interpreter paths in /nix/store/hkz5zf0xwf04rpnb306ypywic9ajxj05-helm-2.11.0-bin
checking for references to /build in /nix/store/hkz5zf0xwf04rpnb306ypywic9ajxj05-helm-2.11.0-bin...
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
```

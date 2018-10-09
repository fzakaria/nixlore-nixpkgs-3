From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.12.0 -> 1.12.1
Date: Tue, 09 Oct 2018 11:14:25 +0000
Message-ID: <48103.c428153548@nixpkgs.nixlore.dev>
In-Reply-To: <48103@nixpkgs.nixlore.dev>
References: <48103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48103#issuecomment-428153548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48103&attempt_id=2e870d1a-4378-40ee-8fc4-13efa71cb808)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qh17i0lhmrz1hckljbripkr7a059k92m-kubernetes-1.12.1-man
checking for references to /build in /nix/store/qh17i0lhmrz1hckljbripkr7a059k92m-kubernetes-1.12.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/l8wwh9gdcxs6ng6crjkysr0xpy1j485p-kubernetes-1.12.1-pause
shrinking /nix/store/l8wwh9gdcxs6ng6crjkysr0xpy1j485p-kubernetes-1.12.1-pause/bin/pause
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l8wwh9gdcxs6ng6crjkysr0xpy1j485p-kubernetes-1.12.1-pause/bin
patching script interpreter paths in /nix/store/l8wwh9gdcxs6ng6crjkysr0xpy1j485p-kubernetes-1.12.1-pause
checking for references to /build in /nix/store/l8wwh9gdcxs6ng6crjkysr0xpy1j485p-kubernetes-1.12.1-pause...
/nix/store/nnda531pbzynwjc9q3ixl8h82jgy1sx5-kubernetes-1.12.1
```

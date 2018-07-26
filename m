From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: init at 1.0.4
Date: Thu, 26 Jul 2018 04:07:59 +0000
Message-ID: <43841.c407970267@nixpkgs.nixlore.dev>
In-Reply-To: <43841@nixpkgs.nixlore.dev>
References: <43841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43841#issuecomment-407970267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43841&attempt_id=379631eb-9102-49a3-b5be-2058601ea050)

Attempted: kustomize

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q5lwilwyf19q7j237qrk08dgy6cqcvxn-kustomize-1.0.4-bin
shrinking /nix/store/q5lwilwyf19q7j237qrk08dgy6cqcvxn-kustomize-1.0.4-bin/bin/kustomize
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q5lwilwyf19q7j237qrk08dgy6cqcvxn-kustomize-1.0.4-bin/bin
patching script interpreter paths in /nix/store/q5lwilwyf19q7j237qrk08dgy6cqcvxn-kustomize-1.0.4-bin
checking for references to /build in /nix/store/q5lwilwyf19q7j237qrk08dgy6cqcvxn-kustomize-1.0.4-bin...
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
/nix/store/q5lwilwyf19q7j237qrk08dgy6cqcvxn-kustomize-1.0.4-bin
```

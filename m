From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 1.0.4 -> 1.0.8
Date: Fri, 28 Sep 2018 17:57:55 +0000
Message-ID: <47489.c425517396@nixpkgs.nixlore.dev>
In-Reply-To: <47489@nixpkgs.nixlore.dev>
References: <47489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47489#issuecomment-425517396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47489&attempt_id=942e0b32-7f78-4811-b59d-8774ba208c40)

Attempted: kustomize

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/526axzqczk6ni2izhj3h5by3cfjiss3z-kustomize-1.0.8-bin
shrinking /nix/store/526axzqczk6ni2izhj3h5by3cfjiss3z-kustomize-1.0.8-bin/bin/kustomize
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/526axzqczk6ni2izhj3h5by3cfjiss3z-kustomize-1.0.8-bin/bin
patching script interpreter paths in /nix/store/526axzqczk6ni2izhj3h5by3cfjiss3z-kustomize-1.0.8-bin
checking for references to /build in /nix/store/526axzqczk6ni2izhj3h5by3cfjiss3z-kustomize-1.0.8-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/526axzqczk6ni2izhj3h5by3cfjiss3z-kustomize-1.0.8-bin
```

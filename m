From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quantum-espresso, siesta init packages for density functional theory calculations
Date: Fri, 14 Sep 2018 11:37:55 +0000
Message-ID: <46583.c421332188@nixpkgs.nixlore.dev>
In-Reply-To: <46583@nixpkgs.nixlore.dev>
References: <46583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46583#issuecomment-421332188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46583&attempt_id=58d1b642-bb50-417e-8735-f6bdf1ffbd46)

Attempted: quantum-espresso-mpi, siesta-mpi

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ndydj26kqb1w0k4451q5cnp9ja0s1bvk-siesta-4.1-b3
shrinking /nix/store/ndydj26kqb1w0k4451q5cnp9ja0s1bvk-siesta-4.1-b3/bin/siesta
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ndydj26kqb1w0k4451q5cnp9ja0s1bvk-siesta-4.1-b3/bin
patching script interpreter paths in /nix/store/ndydj26kqb1w0k4451q5cnp9ja0s1bvk-siesta-4.1-b3
checking for references to /build in /nix/store/ndydj26kqb1w0k4451q5cnp9ja0s1bvk-siesta-4.1-b3...
/nix/store/1sbvq70ica0bji997if32r6apkbrnf16-quantum-espresso-6.3
/nix/store/ndydj26kqb1w0k4451q5cnp9ja0s1bvk-siesta-4.1-b3
```

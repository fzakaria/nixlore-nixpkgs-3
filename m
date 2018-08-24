From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11helper: 1.25 -> 1.25.1
Date: Fri, 24 Aug 2018 08:00:06 +0000
Message-ID: <45546.c415683713@nixpkgs.nixlore.dev>
In-Reply-To: <45546@nixpkgs.nixlore.dev>
References: <45546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45546#issuecomment-415683713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45546&attempt_id=ede60f59-f5b9-42ce-949e-114d0e5b67c4)

Attempted: meo

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fcy6f9aaf1pzlr9k8jc3npr7gvzzsmqc-meo-20121113
shrinking /nix/store/fcy6f9aaf1pzlr9k8jc3npr7gvzzsmqc-meo-20121113/bin/meo-gui
shrinking /nix/store/fcy6f9aaf1pzlr9k8jc3npr7gvzzsmqc-meo-20121113/bin/p11
shrinking /nix/store/fcy6f9aaf1pzlr9k8jc3npr7gvzzsmqc-meo-20121113/bin/meo
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fcy6f9aaf1pzlr9k8jc3npr7gvzzsmqc-meo-20121113/bin
patching script interpreter paths in /nix/store/fcy6f9aaf1pzlr9k8jc3npr7gvzzsmqc-meo-20121113
checking for references to /build in /nix/store/fcy6f9aaf1pzlr9k8jc3npr7gvzzsmqc-meo-20121113...
/nix/store/fcy6f9aaf1pzlr9k8jc3npr7gvzzsmqc-meo-20121113
```

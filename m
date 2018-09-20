From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glxinfo: 8.3.0 -> 8.4.0
Date: Thu, 20 Sep 2018 09:02:44 +0000
Message-ID: <46943.c423102665@nixpkgs.nixlore.dev>
In-Reply-To: <46943@nixpkgs.nixlore.dev>
References: <46943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46943#issuecomment-423102665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46943&attempt_id=e05e9937-16aa-4d84-b7ec-60528cc976a1)

Attempted: glxinfo

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5vixa3lda0p2ivc8h3888b3q3miljk83-glxinfo-8.4.0
shrinking /nix/store/5vixa3lda0p2ivc8h3888b3q3miljk83-glxinfo-8.4.0/bin/glxgears
shrinking /nix/store/5vixa3lda0p2ivc8h3888b3q3miljk83-glxinfo-8.4.0/bin/glxinfo
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5vixa3lda0p2ivc8h3888b3q3miljk83-glxinfo-8.4.0/bin
patching script interpreter paths in /nix/store/5vixa3lda0p2ivc8h3888b3q3miljk83-glxinfo-8.4.0
checking for references to /build in /nix/store/5vixa3lda0p2ivc8h3888b3q3miljk83-glxinfo-8.4.0...
/nix/store/5vixa3lda0p2ivc8h3888b3q3miljk83-glxinfo-8.4.0
```

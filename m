From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abduco: refactor (compile on darwin)
Date: Fri, 21 Sep 2018 18:07:13 +0000
Message-ID: <47124.c423624586@nixpkgs.nixlore.dev>
In-Reply-To: <47124@nixpkgs.nixlore.dev>
References: <47124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47124#issuecomment-423624586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47124&attempt_id=60dd62f9-67f2-4158-85d7-923ed63d96ab)

Attempted: abduco

Partial log (click to expand)
```
installing manual page to /nix/store/wpwygf1iiyf4cgggmkq29n4w0k36rn1d-abduco-0.6/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wpwygf1iiyf4cgggmkq29n4w0k36rn1d-abduco-0.6
shrinking /nix/store/wpwygf1iiyf4cgggmkq29n4w0k36rn1d-abduco-0.6/bin/abduco
gzipping man pages under /nix/store/wpwygf1iiyf4cgggmkq29n4w0k36rn1d-abduco-0.6/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wpwygf1iiyf4cgggmkq29n4w0k36rn1d-abduco-0.6/bin
patching script interpreter paths in /nix/store/wpwygf1iiyf4cgggmkq29n4w0k36rn1d-abduco-0.6
checking for references to /build in /nix/store/wpwygf1iiyf4cgggmkq29n4w0k36rn1d-abduco-0.6...
/nix/store/wpwygf1iiyf4cgggmkq29n4w0k36rn1d-abduco-0.6
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 8.0.2 -> 8.1.0
Date: Wed, 27 Jun 2018 23:31:09 +0000
Message-ID: <42684.c400862362@nixpkgs.nixlore.dev>
In-Reply-To: <42684@nixpkgs.nixlore.dev>
References: <42684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42684#issuecomment-400862362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42684&attempt_id=cc62a3aa-fab2-4905-a16f-7d6760dbd633)

Attempted: qpdf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/razzvvhaim31v0qmv2f55y9w3659bdyy-qpdf-8.1.0
shrinking /nix/store/razzvvhaim31v0qmv2f55y9w3659bdyy-qpdf-8.1.0/bin/qpdf
shrinking /nix/store/razzvvhaim31v0qmv2f55y9w3659bdyy-qpdf-8.1.0/bin/zlib-flate
shrinking /nix/store/razzvvhaim31v0qmv2f55y9w3659bdyy-qpdf-8.1.0/lib/libqpdf.so.21.1.0
gzipping man pages under /nix/store/razzvvhaim31v0qmv2f55y9w3659bdyy-qpdf-8.1.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/razzvvhaim31v0qmv2f55y9w3659bdyy-qpdf-8.1.0/lib  /nix/store/razzvvhaim31v0qmv2f55y9w3659bdyy-qpdf-8.1.0/bin
patching script interpreter paths in /nix/store/razzvvhaim31v0qmv2f55y9w3659bdyy-qpdf-8.1.0
checking for references to /build in /nix/store/razzvvhaim31v0qmv2f55y9w3659bdyy-qpdf-8.1.0...
/nix/store/razzvvhaim31v0qmv2f55y9w3659bdyy-qpdf-8.1.0
```

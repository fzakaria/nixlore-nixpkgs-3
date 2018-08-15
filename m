From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] libmspack: 0.6alpha -> 0.7.1alpha
Date: Wed, 15 Aug 2018 22:39:27 +0000
Message-ID: <45094.c413361423@nixpkgs.nixlore.dev>
In-Reply-To: <45094@nixpkgs.nixlore.dev>
References: <45094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45094#issuecomment-413361423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45094&attempt_id=b5d4feb7-cd9c-4dc5-bab7-f6b393517fb7)

Attempted: libmspack

Partial log (click to expand)
```
shrinking /nix/store/gm4q6h8r8wri5kkj6fq0wij0pdss4dq1-libmspack-0.7.1alpha/bin/msexpand
shrinking /nix/store/gm4q6h8r8wri5kkj6fq0wij0pdss4dq1-libmspack-0.7.1alpha/bin/oabextract
shrinking /nix/store/gm4q6h8r8wri5kkj6fq0wij0pdss4dq1-libmspack-0.7.1alpha/bin/chmextract
shrinking /nix/store/gm4q6h8r8wri5kkj6fq0wij0pdss4dq1-libmspack-0.7.1alpha/bin/cabrip
shrinking /nix/store/gm4q6h8r8wri5kkj6fq0wij0pdss4dq1-libmspack-0.7.1alpha/lib/libmspack.so.0.1.0
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gm4q6h8r8wri5kkj6fq0wij0pdss4dq1-libmspack-0.7.1alpha/lib  /nix/store/gm4q6h8r8wri5kkj6fq0wij0pdss4dq1-libmspack-0.7.1alpha/bin
patching script interpreter paths in /nix/store/gm4q6h8r8wri5kkj6fq0wij0pdss4dq1-libmspack-0.7.1alpha
checking for references to /build in /nix/store/gm4q6h8r8wri5kkj6fq0wij0pdss4dq1-libmspack-0.7.1alpha...
/nix/store/gm4q6h8r8wri5kkj6fq0wij0pdss4dq1-libmspack-0.7.1alpha
```

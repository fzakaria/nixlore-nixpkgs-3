From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] libmspack: 0.6alpha -> 0.7.1alpha
Date: Thu, 16 Aug 2018 08:06:44 +0000
Message-ID: <45094.c413461623@nixpkgs.nixlore.dev>
In-Reply-To: <45094@nixpkgs.nixlore.dev>
References: <45094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45094#issuecomment-413461623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45094&attempt_id=67c48221-1a85-436e-b1bf-23f6ce005464)

Attempted: libmspack, libtiff, libxml2, openssl_1_0_2, openssl_1_1_0

Partial log (click to expand)
```
shrinking /nix/store/gm4q6h8r8wri5kkj6fq0wij0pdss4dq1-libmspack-0.7.1alpha/bin/chmextract
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gm4q6h8r8wri5kkj6fq0wij0pdss4dq1-libmspack-0.7.1alpha/lib  /nix/store/gm4q6h8r8wri5kkj6fq0wij0pdss4dq1-libmspack-0.7.1alpha/bin
patching script interpreter paths in /nix/store/gm4q6h8r8wri5kkj6fq0wij0pdss4dq1-libmspack-0.7.1alpha
checking for references to /build in /nix/store/gm4q6h8r8wri5kkj6fq0wij0pdss4dq1-libmspack-0.7.1alpha...
/nix/store/gm4q6h8r8wri5kkj6fq0wij0pdss4dq1-libmspack-0.7.1alpha
/nix/store/gyk0ga511fk9lg18rwlfd7hbq6wpyhd3-libtiff-4.0.9-bin
/nix/store/vywwsqjz3gpdrqc3hpilw8s043xzmmwc-libxml2-2.9.7-bin
/nix/store/3wmhxc5wfcqrsh1q1yvwkf20bhwrg923-openssl-1.0.2p-bin
/nix/store/pybhczdbj9m9g82nwdrbbg87qrzwplh8-openssl-1.1.0i-bin
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssl: 1.1.1a, 1.0.2q - security fixes
Date: Tue, 20 Nov 2018 20:53:03 +0000
Message-ID: <50856.c440425505@nixpkgs.nixlore.dev>
In-Reply-To: <50856@nixpkgs.nixlore.dev>
References: <50856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50856#issuecomment-440425505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50856&attempt_id=f7ce4abd-b67e-4f42-9ea5-08e69c7e2ab8)

Attempted: openssl

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/mzd8160284k7x5sbppf42qa2r1rw321d-openssl-1.0.2q
checking for references to /build in /nix/store/mzd8160284k7x5sbppf42qa2r1rw321d-openssl-1.0.2q...
shrinking RPATHs of ELF executables and libraries in /nix/store/7wmlsxkimi6lwkm2s17a9pasjsjm66a3-openssl-1.0.2q-man
gzipping man pages under /nix/store/7wmlsxkimi6lwkm2s17a9pasjsjm66a3-openssl-1.0.2q-man/share/man/
patching script interpreter paths in /nix/store/7wmlsxkimi6lwkm2s17a9pasjsjm66a3-openssl-1.0.2q-man
checking for references to /build in /nix/store/7wmlsxkimi6lwkm2s17a9pasjsjm66a3-openssl-1.0.2q-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/c9b8jdfrpn8ic4y70qk134dwiaxybk45-openssl-1.0.2q-debug
patching script interpreter paths in /nix/store/c9b8jdfrpn8ic4y70qk134dwiaxybk45-openssl-1.0.2q-debug
checking for references to /build in /nix/store/c9b8jdfrpn8ic4y70qk134dwiaxybk45-openssl-1.0.2q-debug...
/nix/store/jksags2n3b6mrl3vr3linjg84xvrnj5j-openssl-1.0.2q-bin
```

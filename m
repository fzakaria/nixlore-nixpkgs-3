From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: security updates
Date: Tue, 20 Nov 2018 16:36:02 +0000
Message-ID: <50846.c440339281@nixpkgs.nixlore.dev>
In-Reply-To: <50846@nixpkgs.nixlore.dev>
References: <50846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50846#issuecomment-440339281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50846&attempt_id=a6275a64-c38a-4204-a86e-5b484b314753)

Attempted: openssl, openssl_1_1

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/zx1zn4z7jrp8243ymf8l25bkb47iw9pr-openssl-1.0.2q
checking for references to /build/ in /nix/store/zx1zn4z7jrp8243ymf8l25bkb47iw9pr-openssl-1.0.2q...
shrinking RPATHs of ELF executables and libraries in /nix/store/9ka90vlg0nbljgq5nyyh78qln5352pw6-openssl-1.0.2q-man
gzipping man pages under /nix/store/9ka90vlg0nbljgq5nyyh78qln5352pw6-openssl-1.0.2q-man/share/man/
patching script interpreter paths in /nix/store/9ka90vlg0nbljgq5nyyh78qln5352pw6-openssl-1.0.2q-man
checking for references to /build/ in /nix/store/9ka90vlg0nbljgq5nyyh78qln5352pw6-openssl-1.0.2q-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/6gnpz2b8wyskzv9xrff1al9kwz7k1bfj-openssl-1.0.2q-debug
patching script interpreter paths in /nix/store/6gnpz2b8wyskzv9xrff1al9kwz7k1bfj-openssl-1.0.2q-debug
checking for references to /build/ in /nix/store/6gnpz2b8wyskzv9xrff1al9kwz7k1bfj-openssl-1.0.2q-debug...
error: build of '/nix/store/9vqx1c5nxrgkr2zsvgkqjh5gm4nbv1l2-openssl-1.1.1a.drv' failed
```

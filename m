From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: security updates
Date: Tue, 20 Nov 2018 17:20:08 +0000
Message-ID: <50846.c440356367@nixpkgs.nixlore.dev>
In-Reply-To: <50846@nixpkgs.nixlore.dev>
References: <50846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50846#issuecomment-440356367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50846&attempt_id=4e93bf9c-316d-468b-bdf2-06c36ad842c4)

Attempted: openssl, openssl_1_1

Partial log (click to expand)
```
checking for references to /build/ in /nix/store/fc9x7s870ybs68nfrwn8dg94q4qvm2l6-openssl-1.1.1a...
shrinking RPATHs of ELF executables and libraries in /nix/store/5aa5mgg6rmq0r002r5b720rvp4zbbpv2-openssl-1.1.1a-man
gzipping man pages under /nix/store/5aa5mgg6rmq0r002r5b720rvp4zbbpv2-openssl-1.1.1a-man/share/man/
patching script interpreter paths in /nix/store/5aa5mgg6rmq0r002r5b720rvp4zbbpv2-openssl-1.1.1a-man
checking for references to /build/ in /nix/store/5aa5mgg6rmq0r002r5b720rvp4zbbpv2-openssl-1.1.1a-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/m02kyj0pd37542f2kc7649rcvszyi70v-openssl-1.1.1a-debug
patching script interpreter paths in /nix/store/m02kyj0pd37542f2kc7649rcvszyi70v-openssl-1.1.1a-debug
checking for references to /build/ in /nix/store/m02kyj0pd37542f2kc7649rcvszyi70v-openssl-1.1.1a-debug...
/nix/store/zjbwffk9jhsfdjrdwqv866g9pqqixfka-openssl-1.0.2q-bin
/nix/store/55y2v5x3qdljz5cw17s82akhpxr51f6z-openssl-1.1.1a-bin
```

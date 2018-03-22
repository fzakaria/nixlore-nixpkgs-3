From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update systemd and unbreak staging
Date: Thu, 22 Mar 2018 20:41:55 +0000
Message-ID: <37647.c375450579@nixpkgs.nixlore.dev>
In-Reply-To: <37647@nixpkgs.nixlore.dev>
References: <37647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37647#issuecomment-375450579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37647&attempt_id=0ecbec1a-09c0-4249-9ecf-279cf82c14d4)

Attempted: systemd

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/5qk1anhb954s9a90aag8iisqhxs69yry-gnutls-3.6.2-man
checking for references to /build in /nix/store/5qk1anhb954s9a90aag8iisqhxs69yry-gnutls-3.6.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/mfqxrmbbzjjzsbdvhzhz8lwlc7ysks4f-gnutls-3.6.2-devdoc
gzipping man pages under /nix/store/mfqxrmbbzjjzsbdvhzhz8lwlc7ysks4f-gnutls-3.6.2-devdoc/share/man/
strip is /nix/store/fzawmqln44kzgaf4x36h1wycfsamgnnl-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mfqxrmbbzjjzsbdvhzhz8lwlc7ysks4f-gnutls-3.6.2-devdoc
checking for references to /build in /nix/store/mfqxrmbbzjjzsbdvhzhz8lwlc7ysks4f-gnutls-3.6.2-devdoc...
cannot build derivation '/nix/store/v9gzlgiribh8g5kkd8kvbkn5bfm8p6pl-libmicrohttpd-0.9.59.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yr86na157n1jnpv07qmm0vg3i138d297-systemd-238.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/yr86na157n1jnpv07qmm0vg3i138d297-systemd-238.drv' failed
```

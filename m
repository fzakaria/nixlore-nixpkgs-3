From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: add SSL_CERT_FILE
Date: Sat, 13 Oct 2018 13:09:04 +0000
Message-ID: <48317.c429540627@nixpkgs.nixlore.dev>
In-Reply-To: <48317@nixpkgs.nixlore.dev>
References: <48317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48317#issuecomment-429540627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48317&attempt_id=c5824875-443a-4609-a47d-d7c1f1fdcd14)

Attempted: gnutls

Partial log (click to expand)
```
gzipping man pages under /nix/store/la2r4kkn34dxxkmjy4n87f491r51lqkd-gnutls-3.6.2-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/la2r4kkn34dxxkmjy4n87f491r51lqkd-gnutls-3.6.2-man
checking for references to /build in /nix/store/la2r4kkn34dxxkmjy4n87f491r51lqkd-gnutls-3.6.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/fka8y3gbizijyn7v9wn5yzx8nfkxwnpx-gnutls-3.6.2-devdoc
gzipping man pages under /nix/store/fka8y3gbizijyn7v9wn5yzx8nfkxwnpx-gnutls-3.6.2-devdoc/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fka8y3gbizijyn7v9wn5yzx8nfkxwnpx-gnutls-3.6.2-devdoc
checking for references to /build in /nix/store/fka8y3gbizijyn7v9wn5yzx8nfkxwnpx-gnutls-3.6.2-devdoc...
/nix/store/56r2zapbr6baplk2k5jw4dj5c6bficak-gnutls-3.6.2-bin
```

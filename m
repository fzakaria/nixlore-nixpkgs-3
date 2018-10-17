From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: add SSL_CERT_FILE
Date: Wed, 17 Oct 2018 09:11:47 +0000
Message-ID: <48317.c430551774@nixpkgs.nixlore.dev>
In-Reply-To: <48317@nixpkgs.nixlore.dev>
References: <48317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48317#issuecomment-430551774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48317&attempt_id=6e5bee18-0724-4ff1-bb6a-f75e830ef8df)

Attempted: gnutls

Partial log (click to expand)
```
gzipping man pages under /nix/store/9zs2c9xrnvmzv6m1l2s16jnflkb7zncq-gnutls-3.6.2-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9zs2c9xrnvmzv6m1l2s16jnflkb7zncq-gnutls-3.6.2-man
checking for references to /build in /nix/store/9zs2c9xrnvmzv6m1l2s16jnflkb7zncq-gnutls-3.6.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/35z25yx9cgy946ljjvr3l85k9gkcfs8b-gnutls-3.6.2-devdoc
gzipping man pages under /nix/store/35z25yx9cgy946ljjvr3l85k9gkcfs8b-gnutls-3.6.2-devdoc/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/35z25yx9cgy946ljjvr3l85k9gkcfs8b-gnutls-3.6.2-devdoc
checking for references to /build in /nix/store/35z25yx9cgy946ljjvr3l85k9gkcfs8b-gnutls-3.6.2-devdoc...
/nix/store/jjpsckz9d1q4s7qr12qh7fx9gjbfawlr-gnutls-3.6.2-bin
```

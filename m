From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: add SSL_CERT_FILE
Date: Sat, 13 Oct 2018 15:07:00 +0000
Message-ID: <48317.c429549298@nixpkgs.nixlore.dev>
In-Reply-To: <48317@nixpkgs.nixlore.dev>
References: <48317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48317#issuecomment-429549298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48317&attempt_id=497f924f-868a-45e3-9406-20a1dcb9da59)

Attempted: gnutls

Partial log (click to expand)
```
gzipping man pages under /nix/store/1y7888nqn3397bvipm14wfg0z9h3716c-gnutls-3.6.2-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1y7888nqn3397bvipm14wfg0z9h3716c-gnutls-3.6.2-man
checking for references to /build in /nix/store/1y7888nqn3397bvipm14wfg0z9h3716c-gnutls-3.6.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/mkay7a6ljcvkwli4jgq6in52bq8vd4m6-gnutls-3.6.2-devdoc
gzipping man pages under /nix/store/mkay7a6ljcvkwli4jgq6in52bq8vd4m6-gnutls-3.6.2-devdoc/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mkay7a6ljcvkwli4jgq6in52bq8vd4m6-gnutls-3.6.2-devdoc
checking for references to /build in /nix/store/mkay7a6ljcvkwli4jgq6in52bq8vd4m6-gnutls-3.6.2-devdoc...
/nix/store/g6w3zrpx0rbx4yn2pg1ff24hgs9rw9hf-gnutls-3.6.2-bin
```

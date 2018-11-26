From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.3.1 -> 3.3.2
Date: Mon, 26 Nov 2018 15:53:24 +0000
Message-ID: <51063.c441689284@nixpkgs.nixlore.dev>
In-Reply-To: <51063@nixpkgs.nixlore.dev>
References: <51063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51063#issuecomment-441689284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51063&attempt_id=af987d40-1ccc-4412-ab75-9b2c534f9321)

Attempted: postfix

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/kmskcfrf1pj6xz66jdxbia5d6yxvqf75-postfix-3.3.2/libexec  /nix/store/kmskcfrf1pj6xz66jdxbia5d6yxvqf75-postfix-3.3.2/bin  /nix/store/kmskcfrf1pj6xz66jdxbia5d6yxvqf75-postfix-3.3.2/sbin
patching script interpreter paths in /nix/store/kmskcfrf1pj6xz66jdxbia5d6yxvqf75-postfix-3.3.2
/nix/store/kmskcfrf1pj6xz66jdxbia5d6yxvqf75-postfix-3.3.2/libexec/postfix/.postfix-script-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
/nix/store/kmskcfrf1pj6xz66jdxbia5d6yxvqf75-postfix-3.3.2/libexec/postfix/.post-install-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
/nix/store/kmskcfrf1pj6xz66jdxbia5d6yxvqf75-postfix-3.3.2/libexec/postfix/postmulti-script: interpreter directive changed from " /bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
/nix/store/kmskcfrf1pj6xz66jdxbia5d6yxvqf75-postfix-3.3.2/libexec/postfix/postfix-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
/nix/store/kmskcfrf1pj6xz66jdxbia5d6yxvqf75-postfix-3.3.2/libexec/postfix/postfix-tls-script: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/kmskcfrf1pj6xz66jdxbia5d6yxvqf75-postfix-3.3.2...
moving /nix/store/kmskcfrf1pj6xz66jdxbia5d6yxvqf75-postfix-3.3.2/sbin/* to /nix/store/kmskcfrf1pj6xz66jdxbia5d6yxvqf75-postfix-3.3.2/bin
/nix/store/kmskcfrf1pj6xz66jdxbia5d6yxvqf75-postfix-3.3.2
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: enable ldap support by default
Date: Mon, 15 Oct 2018 12:20:43 +0000
Message-ID: <48458.c429831225@nixpkgs.nixlore.dev>
In-Reply-To: <48458@nixpkgs.nixlore.dev>
References: <48458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48458#issuecomment-429831225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48458&attempt_id=64711142-6330-4a54-bfa5-2e9c7fad514f)

Attempted: postfix

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dmkz9hsxqwknrg4rl5gsfdc074i8r448-postfix-3.3.1/libexec  /nix/store/dmkz9hsxqwknrg4rl5gsfdc074i8r448-postfix-3.3.1/bin  /nix/store/dmkz9hsxqwknrg4rl5gsfdc074i8r448-postfix-3.3.1/sbin
patching script interpreter paths in /nix/store/dmkz9hsxqwknrg4rl5gsfdc074i8r448-postfix-3.3.1
/nix/store/dmkz9hsxqwknrg4rl5gsfdc074i8r448-postfix-3.3.1/libexec/postfix/.postfix-script-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/dmkz9hsxqwknrg4rl5gsfdc074i8r448-postfix-3.3.1/libexec/postfix/.post-install-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/dmkz9hsxqwknrg4rl5gsfdc074i8r448-postfix-3.3.1/libexec/postfix/postmulti-script: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/dmkz9hsxqwknrg4rl5gsfdc074i8r448-postfix-3.3.1/libexec/postfix/postfix-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/dmkz9hsxqwknrg4rl5gsfdc074i8r448-postfix-3.3.1/libexec/postfix/postfix-tls-script: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/dmkz9hsxqwknrg4rl5gsfdc074i8r448-postfix-3.3.1...
moving /nix/store/dmkz9hsxqwknrg4rl5gsfdc074i8r448-postfix-3.3.1/sbin/* to /nix/store/dmkz9hsxqwknrg4rl5gsfdc074i8r448-postfix-3.3.1/bin
```

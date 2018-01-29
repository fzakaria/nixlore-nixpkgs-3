From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.2.4 -> 3.2.5
Date: Mon, 29 Jan 2018 03:30:54 +0000
Message-ID: <34369.r92085286@nixpkgs.nixlore.dev>
In-Reply-To: <34369@nixpkgs.nixlore.dev>
References: <34369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34369#pullrequestreview-92085286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34369)

Partial log (click to expand)
```
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mqq71j23ghlc8imr1brzaq7jwa0w0y16-postfix-3.2.5/libexec  /nix/store/mqq71j23ghlc8imr1brzaq7jwa0w0y16-postfix-3.2.5/bin  /nix/store/mqq71j23ghlc8imr1brzaq7jwa0w0y16-postfix-3.2.5/sbin 
patching script interpreter paths in /nix/store/mqq71j23ghlc8imr1brzaq7jwa0w0y16-postfix-3.2.5
/nix/store/mqq71j23ghlc8imr1brzaq7jwa0w0y16-postfix-3.2.5/libexec/postfix/postfix-tls-script: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/mqq71j23ghlc8imr1brzaq7jwa0w0y16-postfix-3.2.5/libexec/postfix/postfix-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/mqq71j23ghlc8imr1brzaq7jwa0w0y16-postfix-3.2.5/libexec/postfix/postmulti-script: interpreter directive changed from " /bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/mqq71j23ghlc8imr1brzaq7jwa0w0y16-postfix-3.2.5/libexec/postfix/.post-install-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/mqq71j23ghlc8imr1brzaq7jwa0w0y16-postfix-3.2.5/libexec/postfix/.postfix-script-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-postfix-3.2.5.drv-0 in /nix/store/mqq71j23ghlc8imr1brzaq7jwa0w0y16-postfix-3.2.5...
moving /nix/store/mqq71j23ghlc8imr1brzaq7jwa0w0y16-postfix-3.2.5/sbin/* to /nix/store/mqq71j23ghlc8imr1brzaq7jwa0w0y16-postfix-3.2.5/bin
```

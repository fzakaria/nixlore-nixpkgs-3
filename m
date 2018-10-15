From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: enable ldap support by default
Date: Mon, 15 Oct 2018 12:19:22 +0000
Message-ID: <48458.c429830800@nixpkgs.nixlore.dev>
In-Reply-To: <48458@nixpkgs.nixlore.dev>
References: <48458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48458#issuecomment-429830800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48458&attempt_id=557f1b90-e800-46fe-b802-47709218f49d)

Attempted: postfix

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i942xg2v2mxnayj0y2q01285lcs7xil6-postfix-3.3.1/libexec  /nix/store/i942xg2v2mxnayj0y2q01285lcs7xil6-postfix-3.3.1/bin  /nix/store/i942xg2v2mxnayj0y2q01285lcs7xil6-postfix-3.3.1/sbin
patching script interpreter paths in /nix/store/i942xg2v2mxnayj0y2q01285lcs7xil6-postfix-3.3.1
/nix/store/i942xg2v2mxnayj0y2q01285lcs7xil6-postfix-3.3.1/libexec/postfix/postmulti-script: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/i942xg2v2mxnayj0y2q01285lcs7xil6-postfix-3.3.1/libexec/postfix/.post-install-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/i942xg2v2mxnayj0y2q01285lcs7xil6-postfix-3.3.1/libexec/postfix/.postfix-script-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/i942xg2v2mxnayj0y2q01285lcs7xil6-postfix-3.3.1/libexec/postfix/postfix-tls-script: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/i942xg2v2mxnayj0y2q01285lcs7xil6-postfix-3.3.1/libexec/postfix/postfix-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/i942xg2v2mxnayj0y2q01285lcs7xil6-postfix-3.3.1...
moving /nix/store/i942xg2v2mxnayj0y2q01285lcs7xil6-postfix-3.3.1/sbin/* to /nix/store/i942xg2v2mxnayj0y2q01285lcs7xil6-postfix-3.3.1/bin
```

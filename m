From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.3.1 -> 3.3.2
Date: Mon, 26 Nov 2018 15:49:37 +0000
Message-ID: <51063.c441687758@nixpkgs.nixlore.dev>
In-Reply-To: <51063@nixpkgs.nixlore.dev>
References: <51063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51063#issuecomment-441687758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51063&attempt_id=5e736c59-6d53-4af2-b488-9714fdc1bbe8)

Attempted: postfix

Partial log (click to expand)
```
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/phj26s33cchsalyqvz4mgrrgcx722bj4-postfix-3.3.2/libexec  /nix/store/phj26s33cchsalyqvz4mgrrgcx722bj4-postfix-3.3.2/bin  /nix/store/phj26s33cchsalyqvz4mgrrgcx722bj4-postfix-3.3.2/sbin
patching script interpreter paths in /nix/store/phj26s33cchsalyqvz4mgrrgcx722bj4-postfix-3.3.2
/nix/store/phj26s33cchsalyqvz4mgrrgcx722bj4-postfix-3.3.2/libexec/postfix/.post-install-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/phj26s33cchsalyqvz4mgrrgcx722bj4-postfix-3.3.2/libexec/postfix/postfix-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/phj26s33cchsalyqvz4mgrrgcx722bj4-postfix-3.3.2/libexec/postfix/postmulti-script: interpreter directive changed from " /bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/phj26s33cchsalyqvz4mgrrgcx722bj4-postfix-3.3.2/libexec/postfix/.postfix-script-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/phj26s33cchsalyqvz4mgrrgcx722bj4-postfix-3.3.2/libexec/postfix/postfix-tls-script: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/phj26s33cchsalyqvz4mgrrgcx722bj4-postfix-3.3.2...
moving /nix/store/phj26s33cchsalyqvz4mgrrgcx722bj4-postfix-3.3.2/sbin/* to /nix/store/phj26s33cchsalyqvz4mgrrgcx722bj4-postfix-3.3.2/bin
```

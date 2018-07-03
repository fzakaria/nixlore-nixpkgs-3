From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: 5.6.3 -> 5.7.0dr4
Date: Tue, 03 Jul 2018 23:08:22 +0000
Message-ID: <42955.c402316852@nixpkgs.nixlore.dev>
In-Reply-To: <42955@nixpkgs.nixlore.dev>
References: <42955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42955#issuecomment-402316852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42955&attempt_id=bb0235e8-65cb-4ded-bf7a-9710d7715e94)

Attempted: strongswan

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/n9smsh4bm26v7ky3w9yf7gj53jzyj3wf-strongswan-5.7.0dr4/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n9smsh4bm26v7ky3w9yf7gj53jzyj3wf-strongswan-5.7.0dr4/lib  /nix/store/n9smsh4bm26v7ky3w9yf7gj53jzyj3wf-strongswan-5.7.0dr4/libexec  /nix/store/n9smsh4bm26v7ky3w9yf7gj53jzyj3wf-strongswan-5.7.0dr4/bin  /nix/store/n9smsh4bm26v7ky3w9yf7gj53jzyj3wf-strongswan-5.7.0dr4/sbin
patching script interpreter paths in /nix/store/n9smsh4bm26v7ky3w9yf7gj53jzyj3wf-strongswan-5.7.0dr4
/nix/store/n9smsh4bm26v7ky3w9yf7gj53jzyj3wf-strongswan-5.7.0dr4/sbin/ipsec: interpreter directive changed from " /bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/n9smsh4bm26v7ky3w9yf7gj53jzyj3wf-strongswan-5.7.0dr4/libexec/ipsec/_updown: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/n9smsh4bm26v7ky3w9yf7gj53jzyj3wf-strongswan-5.7.0dr4...
moving /nix/store/n9smsh4bm26v7ky3w9yf7gj53jzyj3wf-strongswan-5.7.0dr4/sbin/* to /nix/store/n9smsh4bm26v7ky3w9yf7gj53jzyj3wf-strongswan-5.7.0dr4/bin
/nix/store/n9smsh4bm26v7ky3w9yf7gj53jzyj3wf-strongswan-5.7.0dr4
```

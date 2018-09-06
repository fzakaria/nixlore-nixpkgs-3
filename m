From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: patch `_setxkbmap` completion script
Date: Thu, 06 Sep 2018 13:49:06 +0000
Message-ID: <46152.c419100300@nixpkgs.nixlore.dev>
In-Reply-To: <46152@nixpkgs.nixlore.dev>
References: <46152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46152#issuecomment-419100300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46152&attempt_id=9d0cc27e-00ae-41a3-8f05-8bf248140d4d)

Attempted: zsh

Partial log (click to expand)
```
shrinking /nix/store/cq2b66s3iiav9irs99qild3dpkgwsz3q-zsh-5.6/lib/zsh/5.6/zsh/zutil.so
shrinking /nix/store/cq2b66s3iiav9irs99qild3dpkgwsz3q-zsh-5.6/bin/zsh
shrinking /nix/store/cq2b66s3iiav9irs99qild3dpkgwsz3q-zsh-5.6/bin/zsh-5.6
gzipping man pages under /nix/store/cq2b66s3iiav9irs99qild3dpkgwsz3q-zsh-5.6/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cq2b66s3iiav9irs99qild3dpkgwsz3q-zsh-5.6/lib  /nix/store/cq2b66s3iiav9irs99qild3dpkgwsz3q-zsh-5.6/bin
patching script interpreter paths in /nix/store/cq2b66s3iiav9irs99qild3dpkgwsz3q-zsh-5.6
/nix/store/cq2b66s3iiav9irs99qild3dpkgwsz3q-zsh-5.6/share/zsh/5.6/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/cq2b66s3iiav9irs99qild3dpkgwsz3q-zsh-5.6...
/nix/store/cq2b66s3iiav9irs99qild3dpkgwsz3q-zsh-5.6
```

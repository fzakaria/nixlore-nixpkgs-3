From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gremlin-console: init at 3.3.3
Date: Sat, 29 Sep 2018 07:52:00 +0000
Message-ID: <47511.c425625131@nixpkgs.nixlore.dev>
In-Reply-To: <47511@nixpkgs.nixlore.dev>
References: <47511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47511#issuecomment-425625131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47511&attempt_id=5802b39a-0f55-442f-8e44-4745cc3f641a)

Attempted: gremlin-console

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c6fpkdswdnqwafdvl7ylp3g73vrd82a5-gremlin-console-3.3.3/bin
patching script interpreter paths in /nix/store/c6fpkdswdnqwafdvl7ylp3g73vrd82a5-gremlin-console-3.3.3
/nix/store/c6fpkdswdnqwafdvl7ylp3g73vrd82a5-gremlin-console-3.3.3/opt/bin/gremlin-console: interpreter directive changed from "/bin/bash" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/bash"
/nix/store/c6fpkdswdnqwafdvl7ylp3g73vrd82a5-gremlin-console-3.3.3
```

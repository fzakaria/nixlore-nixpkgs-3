From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delve: Build on darwin
Date: Tue, 02 Jan 2018 10:24:58 +0000
Message-ID: <33326.r86111433@nixpkgs.nixlore.dev>
In-Reply-To: <33326@nixpkgs.nixlore.dev>
References: <33326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33326#pullrequestreview-86111433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
/private/tmp/nix-build-delve-0.12.2.drv-0
post-installation fixup
stripping (with flags -S) in /nix/store/nvxy4rm0yd9663x12wynsiac7zns50x5-delve-0.12.2-bin/bin 
patching script interpreter paths in /nix/store/nvxy4rm0yd9663x12wynsiac7zns50x5-delve-0.12.2-bin
patching script interpreter paths in /nix/store/h85ncnzf7h2f0il91h6rx7a4rkyf8fbg-delve-0.12.2
/nix/store/h85ncnzf7h2f0il91h6rx7a4rkyf8fbg-delve-0.12.2/share/go/src/github.com/derekparker/delve/scripts/testsign: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hiv85an0qyzj6ps88f5pvkbbdj8238nj-bash-4.4-p12/bin/bash"
/nix/store/h85ncnzf7h2f0il91h6rx7a4rkyf8fbg-delve-0.12.2/share/go/src/github.com/derekparker/delve/scripts/gencert.sh: interpreter directive changed from "/bin/bash" to "/nix/store/hiv85an0qyzj6ps88f5pvkbbdj8238nj-bash-4.4-p12/bin/bash"
/nix/store/h85ncnzf7h2f0il91h6rx7a4rkyf8fbg-delve-0.12.2/share/go/src/github.com/derekparker/delve/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hiv85an0qyzj6ps88f5pvkbbdj8238nj-bash-4.4-p12/bin/bash"
/nix/store/h85ncnzf7h2f0il91h6rx7a4rkyf8fbg-delve-0.12.2/share/go/src/github.com/derekparker/delve/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hiv85an0qyzj6ps88f5pvkbbdj8238nj-bash-4.4-p12/bin/bash"
/nix/store/nvxy4rm0yd9663x12wynsiac7zns50x5-delve-0.12.2-bin
```

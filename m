From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-sizer: init at 1.0.0
Date: Wed, 07 Mar 2018 14:39:29 +0000
Message-ID: <36419.c371158777@nixpkgs.nixlore.dev>
In-Reply-To: <36419@nixpkgs.nixlore.dev>
References: <36419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36419#issuecomment-371158777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36419&attempt_id=a9e1bbf0-cd1f-40cd-bf59-7a117cc34d04)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ar50shr87ij2v2jdiqk1l38qb7y7xmjx-git-sizer-1.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/ar50shr87ij2v2jdiqk1l38qb7y7xmjx-git-sizer-1.0.0
/nix/store/ar50shr87ij2v2jdiqk1l38qb7y7xmjx-git-sizer-1.0.0/share/go/src/github.com/github/git-sizer/script/bootstrap: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/ar50shr87ij2v2jdiqk1l38qb7y7xmjx-git-sizer-1.0.0/share/go/src/github.com/github/git-sizer/script/build: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/ar50shr87ij2v2jdiqk1l38qb7y7xmjx-git-sizer-1.0.0/share/go/src/github.com/github/git-sizer/script/cibuild: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/ar50shr87ij2v2jdiqk1l38qb7y7xmjx-git-sizer-1.0.0/share/go/src/github.com/github/git-sizer/script/go: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/ar50shr87ij2v2jdiqk1l38qb7y7xmjx-git-sizer-1.0.0/share/go/src/github.com/github/git-sizer/script/install-vendored-go: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/ar50shr87ij2v2jdiqk1l38qb7y7xmjx-git-sizer-1.0.0...
/nix/store/l43pxabvkf2i22wc240axzkypr06wl9y-git-sizer-1.0.0-bin
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ycmd: 2017-11-05 -> 2018-06-14
Date: Fri, 15 Jun 2018 22:28:38 +0000
Message-ID: <42080.c397758051@nixpkgs.nixlore.dev>
In-Reply-To: <42080@nixpkgs.nixlore.dev>
References: <42080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42080#issuecomment-397758051
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42080&attempt_id=134c3a65-35b7-4fbd-b0e6-cbf3682a60ce)

Attempted: ycmd

Partial log (click to expand)
```
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0kfnkpisyws09s1njbcfn01a2za3l82q-ycmd-2018-06-14/lib  /nix/store/0kfnkpisyws09s1njbcfn01a2za3l82q-ycmd-2018-06-14/bin
patching script interpreter paths in /nix/store/0kfnkpisyws09s1njbcfn01a2za3l82q-ycmd-2018-06-14
/nix/store/0kfnkpisyws09s1njbcfn01a2za3l82q-ycmd-2018-06-14/lib/ycmd/third_party/python-future/check_rst.sh: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/0kfnkpisyws09s1njbcfn01a2za3l82q-ycmd-2018-06-14/lib/ycmd/third_party/bottle/docs/_locale/update.sh: interpreter directive changed from "/bin/bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
/nix/store/0kfnkpisyws09s1njbcfn01a2za3l82q-ycmd-2018-06-14/lib/ycmd/third_party/bottle/test/travis_setup.sh: interpreter directive changed from "/bin/bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
/nix/store/0kfnkpisyws09s1njbcfn01a2za3l82q-ycmd-2018-06-14/lib/ycmd/third_party/jedi/travis_install.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
/nix/store/0kfnkpisyws09s1njbcfn01a2za3l82q-ycmd-2018-06-14/lib/ycmd/third_party/jedi/deploy-master.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/0kfnkpisyws09s1njbcfn01a2za3l82q-ycmd-2018-06-14...
/nix/store/0kfnkpisyws09s1njbcfn01a2za3l82q-ycmd-2018-06-14
```

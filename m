From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.4.7 -> 6.4.8
Date: Thu, 17 May 2018 20:11:36 +0000
Message-ID: <40696.c389994686@nixpkgs.nixlore.dev>
In-Reply-To: <40696@nixpkgs.nixlore.dev>
References: <40696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40696#issuecomment-389994686
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40696&attempt_id=18f87545-0fc0-46b7-a6d4-d711ec570bf7)

Attempted: ace

Partial log (click to expand)
```
shrinking /nix/store/yg6b6q4q8qmvjlfdm0aq7074avlpzgxm-ace-6.4.8/lib/libACE.so.6.4.8
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yg6b6q4q8qmvjlfdm0aq7074avlpzgxm-ace-6.4.8/lib  /nix/store/yg6b6q4q8qmvjlfdm0aq7074avlpzgxm-ace-6.4.8/bin
patching script interpreter paths in /nix/store/yg6b6q4q8qmvjlfdm0aq7074avlpzgxm-ace-6.4.8
/nix/store/yg6b6q4q8qmvjlfdm0aq7074avlpzgxm-ace-6.4.8/share/ace/bin/depgen.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/lind05r5ydb20phsj39zf7kyjkavwj02-perl-5.24.3/bin/perl"
/nix/store/yg6b6q4q8qmvjlfdm0aq7074avlpzgxm-ace-6.4.8/share/ace/bin/add_rel_link.sh: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/yg6b6q4q8qmvjlfdm0aq7074avlpzgxm-ace-6.4.8/share/ace/bin/mpc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/lind05r5ydb20phsj39zf7kyjkavwj02-perl-5.24.3/bin/perl"
/nix/store/yg6b6q4q8qmvjlfdm0aq7074avlpzgxm-ace-6.4.8/share/ace/bin/mwc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/lind05r5ydb20phsj39zf7kyjkavwj02-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/yg6b6q4q8qmvjlfdm0aq7074avlpzgxm-ace-6.4.8...
/nix/store/yg6b6q4q8qmvjlfdm0aq7074avlpzgxm-ace-6.4.8
```

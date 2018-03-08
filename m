From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-radar: 0.5 -> 0.6
Date: Thu, 08 Mar 2018 17:04:19 +0000
Message-ID: <36539.c371552905@nixpkgs.nixlore.dev>
In-Reply-To: <36539@nixpkgs.nixlore.dev>
References: <36539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36539#issuecomment-371552905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36539&attempt_id=525ec5b1-6516-4e5a-a28e-fe2bad87dd30)

Partial log (click to expand)
```
no configure script, doing nothing
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4fk31j7i8bnk2d5xq0kwg7phdpabfg4k-git-radar-0.6/bin
patching script interpreter paths in /nix/store/4fk31j7i8bnk2d5xq0kwg7phdpabfg4k-git-radar-0.6
/nix/store/4fk31j7i8bnk2d5xq0kwg7phdpabfg4k-git-radar-0.6/fetch.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/4fk31j7i8bnk2d5xq0kwg7phdpabfg4k-git-radar-0.6/git-radar: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/4fk31j7i8bnk2d5xq0kwg7phdpabfg4k-git-radar-0.6/prompt.bash: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/4fk31j7i8bnk2d5xq0kwg7phdpabfg4k-git-radar-0.6
```

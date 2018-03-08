From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-radar: 0.5 -> 0.6
Date: Thu, 08 Mar 2018 17:04:22 +0000
Message-ID: <36539.c371552932@nixpkgs.nixlore.dev>
In-Reply-To: <36539@nixpkgs.nixlore.dev>
References: <36539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36539#issuecomment-371552932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36539&attempt_id=50a46b70-e9ff-4d32-927d-9ef483480da0)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jps6rx12iqgxihhkg2gdi9k29nv1w2kz-git-radar-0.6
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jps6rx12iqgxihhkg2gdi9k29nv1w2kz-git-radar-0.6/bin 
patching script interpreter paths in /nix/store/jps6rx12iqgxihhkg2gdi9k29nv1w2kz-git-radar-0.6
/nix/store/jps6rx12iqgxihhkg2gdi9k29nv1w2kz-git-radar-0.6/fetch.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/jps6rx12iqgxihhkg2gdi9k29nv1w2kz-git-radar-0.6/prompt.bash: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/jps6rx12iqgxihhkg2gdi9k29nv1w2kz-git-radar-0.6/git-radar: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-git-radar-0.6.drv-0 in /nix/store/jps6rx12iqgxihhkg2gdi9k29nv1w2kz-git-radar-0.6...
/nix/store/jps6rx12iqgxihhkg2gdi9k29nv1w2kz-git-radar-0.6
```

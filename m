From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadpixi-sam: fix on Darwin, bump
Date: Fri, 19 Jan 2018 05:28:20 +0000
Message-ID: <34035.r90015054@nixpkgs.nixlore.dev>
In-Reply-To: <34035@nixpkgs.nixlore.dev>
References: <34035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34035#pullrequestreview-90015054
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
make[1]: Entering directory '/private/tmp/nix-build-deadpixi-sam-unstable-2016-10-08.drv-0/source/rsam'
cp rsam /nix/store/8b1nzmp057zk5wd438akhyrihrsc7apc-deadpixi-sam-unstable-2016-10-08/bin
make[1]: Leaving directory '/private/tmp/nix-build-deadpixi-sam-unstable-2016-10-08.drv-0/source/rsam'
post-installation fixup
gzipping man pages under /nix/store/8b1nzmp057zk5wd438akhyrihrsc7apc-deadpixi-sam-unstable-2016-10-08/share/man/
strip is /nix/store/i1zz228nl3bljcbb83fq0rq7lr7nvv4y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8b1nzmp057zk5wd438akhyrihrsc7apc-deadpixi-sam-unstable-2016-10-08/bin
patching script interpreter paths in /nix/store/8b1nzmp057zk5wd438akhyrihrsc7apc-deadpixi-sam-unstable-2016-10-08
/nix/store/8b1nzmp057zk5wd438akhyrihrsc7apc-deadpixi-sam-unstable-2016-10-08/bin/B: interpreter directive changed from "/bin/sh" to "/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/sh"
/nix/store/8b1nzmp057zk5wd438akhyrihrsc7apc-deadpixi-sam-unstable-2016-10-08
```

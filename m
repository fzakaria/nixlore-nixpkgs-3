From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.16.3
Date: Fri, 23 Mar 2018 00:06:14 +0000
Message-ID: <37672.c375497330@nixpkgs.nixlore.dev>
In-Reply-To: <37672@nixpkgs.nixlore.dev>
References: <37672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37672#issuecomment-375497330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37672&attempt_id=3f93533b-8ebd-4b53-a9ca-bbc686916137)

Attempted: git

Partial log (click to expand)
```
/nix/store/x7dfbhab18jx4f29w01ilm3c7lnn34dh-git-2.16.3/share/git/contrib/examples/git-repack.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y8hqspzivshdj266b32a6iax2fxj6clp-bash-4.4-p19/bin/sh"
/nix/store/x7dfbhab18jx4f29w01ilm3c7lnn34dh-git-2.16.3/share/git/contrib/examples/git-merge.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y8hqspzivshdj266b32a6iax2fxj6clp-bash-4.4-p19/bin/sh"
/nix/store/x7dfbhab18jx4f29w01ilm3c7lnn34dh-git-2.16.3/share/git/contrib/examples/git-clean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y8hqspzivshdj266b32a6iax2fxj6clp-bash-4.4-p19/bin/sh"
/nix/store/x7dfbhab18jx4f29w01ilm3c7lnn34dh-git-2.16.3/share/git/contrib/examples/git-am.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y8hqspzivshdj266b32a6iax2fxj6clp-bash-4.4-p19/bin/sh"
/nix/store/x7dfbhab18jx4f29w01ilm3c7lnn34dh-git-2.16.3/share/git/contrib/examples/git-revert.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y8hqspzivshdj266b32a6iax2fxj6clp-bash-4.4-p19/bin/sh"
/nix/store/x7dfbhab18jx4f29w01ilm3c7lnn34dh-git-2.16.3/share/git-core/templates/hooks/fsmonitor-watchman.sample: interpreter directive changed from "/usr/bin/perl" to "/nix/store/lg3vs5c2pkzlp806axr0hvcx34mwgd05-perl-5.24.3/bin/perl"
/nix/store/x7dfbhab18jx4f29w01ilm3c7lnn34dh-git-2.16.3/libexec/git-core/git-gui--askpass: interpreter directive changed from "/bin/sh" to "/nix/store/y8hqspzivshdj266b32a6iax2fxj6clp-bash-4.4-p19/bin/sh"
/nix/store/x7dfbhab18jx4f29w01ilm3c7lnn34dh-git-2.16.3/libexec/git-core/git-subtree: interpreter directive changed from "/bin/sh" to "/nix/store/y8hqspzivshdj266b32a6iax2fxj6clp-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/x7dfbhab18jx4f29w01ilm3c7lnn34dh-git-2.16.3...
/nix/store/x7dfbhab18jx4f29w01ilm3c7lnn34dh-git-2.16.3
```

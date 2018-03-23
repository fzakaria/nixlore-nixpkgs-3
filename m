From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.16.3
Date: Fri, 23 Mar 2018 01:44:11 +0000
Message-ID: <37672.c375512678@nixpkgs.nixlore.dev>
In-Reply-To: <37672@nixpkgs.nixlore.dev>
References: <37672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37672#issuecomment-375512678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37672&attempt_id=06dc61c0-2f95-45b9-a303-245f1dbef4b4)

Attempted: gitMinimal, git, gitFull

Partial log (click to expand)
```
/nix/store/d41h4j72bxrrw4nz6hsbymjbjp8ana5i-git-2.16.3/share/git/contrib/examples/git-checkout.sh: interpreter directive changed from "/bin/sh" to "/nix/store/6gpx0pwc8hspgraxavc57rjryk3jqsnf-bash-4.4-p19/bin/sh"
/nix/store/d41h4j72bxrrw4nz6hsbymjbjp8ana5i-git-2.16.3/share/git/contrib/examples/git-am.sh: interpreter directive changed from "/bin/sh" to "/nix/store/6gpx0pwc8hspgraxavc57rjryk3jqsnf-bash-4.4-p19/bin/sh"
/nix/store/d41h4j72bxrrw4nz6hsbymjbjp8ana5i-git-2.16.3/share/git-core/templates/hooks/fsmonitor-watchman.sample: interpreter directive changed from "/usr/bin/perl" to "/nix/store/lni4vsijb93r1xviq4793br3z2hgz0nj-perl-5.24.3/bin/perl"
/nix/store/d41h4j72bxrrw4nz6hsbymjbjp8ana5i-git-2.16.3/libexec/git-core/git-gui--askpass: interpreter directive changed from "/bin/sh" to "/nix/store/6gpx0pwc8hspgraxavc57rjryk3jqsnf-bash-4.4-p19/bin/sh"
/nix/store/d41h4j72bxrrw4nz6hsbymjbjp8ana5i-git-2.16.3/libexec/git-core/git-subtree: interpreter directive changed from "/bin/sh" to "/nix/store/6gpx0pwc8hspgraxavc57rjryk3jqsnf-bash-4.4-p19/bin/sh"
/nix/store/d41h4j72bxrrw4nz6hsbymjbjp8ana5i-git-2.16.3/bin/gitk: interpreter directive changed from "/bin/sh" to "/nix/store/6gpx0pwc8hspgraxavc57rjryk3jqsnf-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/d41h4j72bxrrw4nz6hsbymjbjp8ana5i-git-2.16.3...
/nix/store/7n0b2xy2gihcvxypxnrpbiw987vf8c51-git-2.16.3
/nix/store/21n9zb4an8mkjbzhi8012pdx2ckaxf4v-git-2.16.3
/nix/store/d41h4j72bxrrw4nz6hsbymjbjp8ana5i-git-2.16.3
```

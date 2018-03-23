From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.16.3
Date: Fri, 23 Mar 2018 19:39:58 +0000
Message-ID: <37672.c375777243@nixpkgs.nixlore.dev>
In-Reply-To: <37672@nixpkgs.nixlore.dev>
References: <37672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37672#issuecomment-375777243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37672&attempt_id=3c13e2e5-df74-46a0-8ff0-07d8965e7780)

Attempted: git, gitMinimal, gitFull

Partial log (click to expand)
```
/nix/store/k4q90h8wph39zg871mwdrl14fhm57qbj-git-2.16.3/share/git/contrib/credential/netrc/git-credential-netrc: interpreter directive changed from "/usr/bin/perl" to "/nix/store/m3p11k4xm4ray1s0anfw8gkcn9fwmlvl-perl-5.24.3/bin/perl"
/nix/store/k4q90h8wph39zg871mwdrl14fhm57qbj-git-2.16.3/share/git/contrib/credential/netrc/test.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/m3p11k4xm4ray1s0anfw8gkcn9fwmlvl-perl-5.24.3/bin/perl"
/nix/store/k4q90h8wph39zg871mwdrl14fhm57qbj-git-2.16.3/share/git/contrib/diff-highlight/t/t9400-diff-highlight.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3sa90n1ady0r4mbjrrby49k5jckfw9bx-bash-4.4-p19/bin/sh"
/nix/store/k4q90h8wph39zg871mwdrl14fhm57qbj-git-2.16.3/share/git-core/templates/hooks/fsmonitor-watchman.sample: interpreter directive changed from "/usr/bin/perl" to "/nix/store/m3p11k4xm4ray1s0anfw8gkcn9fwmlvl-perl-5.24.3/bin/perl"
/nix/store/k4q90h8wph39zg871mwdrl14fhm57qbj-git-2.16.3/libexec/git-core/git-gui--askpass: interpreter directive changed from "/bin/sh" to "/nix/store/3sa90n1ady0r4mbjrrby49k5jckfw9bx-bash-4.4-p19/bin/sh"
/nix/store/k4q90h8wph39zg871mwdrl14fhm57qbj-git-2.16.3/libexec/git-core/git-subtree: interpreter directive changed from "/bin/sh" to "/nix/store/3sa90n1ady0r4mbjrrby49k5jckfw9bx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/k4q90h8wph39zg871mwdrl14fhm57qbj-git-2.16.3...
/nix/store/5if09wqjjpz0nml0qgdxjr650gpvfv4x-git-2.16.3
/nix/store/4rf67hk860wls75688x6kdg9l5a808ll-git-2.16.3
/nix/store/k4q90h8wph39zg871mwdrl14fhm57qbj-git-2.16.3
```

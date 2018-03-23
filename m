From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.16.3
Date: Fri, 23 Mar 2018 19:47:22 +0000
Message-ID: <37672.c375778957@nixpkgs.nixlore.dev>
In-Reply-To: <37672@nixpkgs.nixlore.dev>
References: <37672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37672#issuecomment-375778957
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37672&attempt_id=5f36eb4a-134f-44cd-bb06-2979543b3c0a)

Attempted: git, gitMinimal, gitFull

Partial log (click to expand)
```
/nix/store/cd02b1wr628jvxvcyj0xc7rjc9g10nkx-git-2.16.3/share/git/contrib/buildsystems/generate: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/0nd3kipnqzmlwlgdw23vzlqqydny7hc0-perl-5.24.3/bin/perl -w"
/nix/store/cd02b1wr628jvxvcyj0xc7rjc9g10nkx-git-2.16.3/share/git/contrib/buildsystems/engine.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/0nd3kipnqzmlwlgdw23vzlqqydny7hc0-perl-5.24.3/bin/perl -w"
/nix/store/cd02b1wr628jvxvcyj0xc7rjc9g10nkx-git-2.16.3/share/git-core/templates/hooks/fsmonitor-watchman.sample: interpreter directive changed from "/usr/bin/perl" to "/nix/store/0nd3kipnqzmlwlgdw23vzlqqydny7hc0-perl-5.24.3/bin/perl"
/nix/store/cd02b1wr628jvxvcyj0xc7rjc9g10nkx-git-2.16.3/libexec/git-core/git-gui--askpass: interpreter directive changed from "/bin/sh" to "/nix/store/raky49nkpdkqyxd02s7qv5wbffnhk1ml-bash-4.4-p19/bin/sh"
/nix/store/cd02b1wr628jvxvcyj0xc7rjc9g10nkx-git-2.16.3/libexec/git-core/git-subtree: interpreter directive changed from "/bin/sh" to "/nix/store/raky49nkpdkqyxd02s7qv5wbffnhk1ml-bash-4.4-p19/bin/sh"
/nix/store/cd02b1wr628jvxvcyj0xc7rjc9g10nkx-git-2.16.3/bin/gitk: interpreter directive changed from "/bin/sh" to "/nix/store/raky49nkpdkqyxd02s7qv5wbffnhk1ml-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/cd02b1wr628jvxvcyj0xc7rjc9g10nkx-git-2.16.3...
/nix/store/sshdw34bcfg1sns4cwyhdqfbqq8j5hm4-git-2.16.3
/nix/store/av8adygkbly1hqxcmgrfdx11jjw7n4h1-git-2.16.3
/nix/store/cd02b1wr628jvxvcyj0xc7rjc9g10nkx-git-2.16.3
```

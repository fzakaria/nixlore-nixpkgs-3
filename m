From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asdf: 3.3.1 -> 3.3.2
Date: Mon, 07 May 2018 12:31:28 +0000
Message-ID: <40117.c387049802@nixpkgs.nixlore.dev>
In-Reply-To: <40117@nixpkgs.nixlore.dev>
References: <40117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40117#issuecomment-387049802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40117&attempt_id=b6f35f25-152b-492f-bf20-f713d4f15de2)

Attempted: asdf

Partial log (click to expand)
```
/nix/store/mcks1swd685sksr4yjrsyfhphzcrw9nk-asdf-3.3.2/lib/common-lisp/asdf/test/good-shell-command: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/mcks1swd685sksr4yjrsyfhphzcrw9nk-asdf-3.3.2/lib/common-lisp/asdf/test/sleeper.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/mcks1swd685sksr4yjrsyfhphzcrw9nk-asdf-3.3.2/lib/common-lisp/asdf/test/run-tests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/mcks1swd685sksr4yjrsyfhphzcrw9nk-asdf-3.3.2/lib/common-lisp/asdf/test/killercontainer.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/mcks1swd685sksr4yjrsyfhphzcrw9nk-asdf-3.3.2/lib/common-lisp/asdf/test/killer.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/mcks1swd685sksr4yjrsyfhphzcrw9nk-asdf-3.3.2/lib/common-lisp/asdf/test/exiter.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/mcks1swd685sksr4yjrsyfhphzcrw9nk-asdf-3.3.2/lib/common-lisp/asdf/doc/undocumented-functions: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
/nix/store/mcks1swd685sksr4yjrsyfhphzcrw9nk-asdf-3.3.2/lib/common-lisp/asdf/bin/bump-version: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/mcks1swd685sksr4yjrsyfhphzcrw9nk-asdf-3.3.2...
/nix/store/mcks1swd685sksr4yjrsyfhphzcrw9nk-asdf-3.3.2
```

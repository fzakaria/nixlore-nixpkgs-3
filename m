From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating plan9port
Date: Mon, 08 Oct 2018 01:57:36 +0000
Message-ID: <47067.c427706061@nixpkgs.nixlore.dev>
In-Reply-To: <47067@nixpkgs.nixlore.dev>
References: <47067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47067#issuecomment-427706061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47067&attempt_id=c81bd337-3fa7-4cf4-8b3f-ba998c9ebc74)

Attempted: plan9port

Partial log (click to expand)
```
/nix/store/hdc61vgv1v6r7wxcg5yag7aib6zbb0g1-plan9port-2018-09-20/plan9/bin/B: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/hdc61vgv1v6r7wxcg5yag7aib6zbb0g1-plan9port-2018-09-20/plan9/configure: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/hdc61vgv1v6r7wxcg5yag7aib6zbb0g1-plan9port-2018-09-20/plan9/dist/isum: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/hdc61vgv1v6r7wxcg5yag7aib6zbb0g1-plan9port-2018-09-20/plan9/dist/buildmk: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/hdc61vgv1v6r7wxcg5yag7aib6zbb0g1-plan9port-2018-09-20/plan9/mac/Plumb.app/Contents/MacOS/plumb: interpreter directive changed from "/bin/bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/hdc61vgv1v6r7wxcg5yag7aib6zbb0g1-plan9port-2018-09-20/plan9/mac/9term.app/Contents/MacOS/9term: interpreter directive changed from "/bin/bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/hdc61vgv1v6r7wxcg5yag7aib6zbb0g1-plan9port-2018-09-20/plan9/lib/git/commit-msg.hook: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/hdc61vgv1v6r7wxcg5yag7aib6zbb0g1-plan9port-2018-09-20/plan9/src/cmd/9660/mk9660.sh: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/hdc61vgv1v6r7wxcg5yag7aib6zbb0g1-plan9port-2018-09-20/plan9/src/libregexp/cvt: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/hdc61vgv1v6r7wxcg5yag7aib6zbb0g1-plan9port-2018-09-20
```

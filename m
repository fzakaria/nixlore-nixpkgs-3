From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Mon, 26 Mar 2018 18:25:32 +0000
Message-ID: <37316.c376264624@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-376264624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37316&attempt_id=e8e79deb-2df9-4049-a31d-30fc8bf12d97)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/wzrwfpxlpsziflg6k7iankcj0b236dd0-qutebrowser-1.2.0/share/qutebrowser/userscripts/qutedmenu: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/wzrwfpxlpsziflg6k7iankcj0b236dd0-qutebrowser-1.2.0/share/qutebrowser/userscripts/readability: interpreter directive changed from "/usr/bin/env python" to "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/bin/python"
/nix/store/wzrwfpxlpsziflg6k7iankcj0b236dd0-qutebrowser-1.2.0/share/qutebrowser/userscripts/ripbang: interpreter directive changed from "/usr/bin/env python" to "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/bin/python"
/nix/store/wzrwfpxlpsziflg6k7iankcj0b236dd0-qutebrowser-1.2.0/share/qutebrowser/userscripts/rss: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/wzrwfpxlpsziflg6k7iankcj0b236dd0-qutebrowser-1.2.0/share/qutebrowser/userscripts/taskadd: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/wzrwfpxlpsziflg6k7iankcj0b236dd0-qutebrowser-1.2.0/share/qutebrowser/userscripts/tor_identity: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/bin/python3"
/nix/store/wzrwfpxlpsziflg6k7iankcj0b236dd0-qutebrowser-1.2.0/share/qutebrowser/userscripts/view_in_mpv: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/wzrwfpxlpsziflg6k7iankcj0b236dd0-qutebrowser-1.2.0...
wrapping `/nix/store/wzrwfpxlpsziflg6k7iankcj0b236dd0-qutebrowser-1.2.0/bin/.qutebrowser-wrapped'...
postPatchMkspecs
```

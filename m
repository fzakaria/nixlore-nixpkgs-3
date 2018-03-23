From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Fri, 23 Mar 2018 13:24:31 +0000
Message-ID: <37316.c375663563@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-375663563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37316&attempt_id=fe62081a-a7d2-4764-9b11-6291697fe5f9)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/ibpwvqykl2ac2w7axbxf3hhl51wh3g79-qutebrowser-1.2.0/share/qutebrowser/userscripts/dmenu_qutebrowser: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/ibpwvqykl2ac2w7axbxf3hhl51wh3g79-qutebrowser-1.2.0/share/qutebrowser/userscripts/taskadd: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/ibpwvqykl2ac2w7axbxf3hhl51wh3g79-qutebrowser-1.2.0/share/qutebrowser/userscripts/rss: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/ibpwvqykl2ac2w7axbxf3hhl51wh3g79-qutebrowser-1.2.0/share/qutebrowser/userscripts/view_in_mpv: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/ibpwvqykl2ac2w7axbxf3hhl51wh3g79-qutebrowser-1.2.0/share/qutebrowser/userscripts/ripbang: interpreter directive changed from "/usr/bin/env python" to "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/bin/python"
/nix/store/ibpwvqykl2ac2w7axbxf3hhl51wh3g79-qutebrowser-1.2.0/share/qutebrowser/userscripts/password_fill: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/ibpwvqykl2ac2w7axbxf3hhl51wh3g79-qutebrowser-1.2.0...
wrapping `/nix/store/ibpwvqykl2ac2w7axbxf3hhl51wh3g79-qutebrowser-1.2.0/bin/.qutebrowser-wrapped'...
postPatchMkspecs
/nix/store/ibpwvqykl2ac2w7axbxf3hhl51wh3g79-qutebrowser-1.2.0
```

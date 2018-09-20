From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth: 1.14.4 -> 1.14.5
Date: Thu, 20 Sep 2018 06:55:03 +0000
Message-ID: <46935.c423062341@nixpkgs.nixlore.dev>
In-Reply-To: <46935@nixpkgs.nixlore.dev>
References: <46935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46935#issuecomment-423062341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46935&attempt_id=254e2566-e04c-4aad-8364-8ffe40a568ad)

Attempted: wesnoth

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hsrfnhksp464ypnwdi6vnsypyykzjx0j-wesnoth-1.14.5
shrinking /nix/store/hsrfnhksp464ypnwdi6vnsypyykzjx0j-wesnoth-1.14.5/bin/wesnothd
shrinking /nix/store/hsrfnhksp464ypnwdi6vnsypyykzjx0j-wesnoth-1.14.5/bin/wesnoth
gzipping man pages under /nix/store/hsrfnhksp464ypnwdi6vnsypyykzjx0j-wesnoth-1.14.5/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hsrfnhksp464ypnwdi6vnsypyykzjx0j-wesnoth-1.14.5/bin
patching script interpreter paths in /nix/store/hsrfnhksp464ypnwdi6vnsypyykzjx0j-wesnoth-1.14.5
/nix/store/hsrfnhksp464ypnwdi6vnsypyykzjx0j-wesnoth-1.14.5/share/wesnoth/data/tools/unit_tree/update-wmlunits: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/hsrfnhksp464ypnwdi6vnsypyykzjx0j-wesnoth-1.14.5...
/nix/store/hsrfnhksp464ypnwdi6vnsypyykzjx0j-wesnoth-1.14.5
```

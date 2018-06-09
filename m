From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 1.0.44 -> 2.0.0
Date: Sat, 09 Jun 2018 20:26:49 +0000
Message-ID: <41695.c395996364@nixpkgs.nixlore.dev>
In-Reply-To: <41695@nixpkgs.nixlore.dev>
References: <41695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41695#issuecomment-395996364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41695&attempt_id=8f52fd9a-d327-4c68-bf3b-20b5f2f6c9fe)

Attempted: keybase

Partial log (click to expand)
```
/nix/store/53j1wbbir5qswpgfz1qg3125w6x1akin-keybase-2.0.0/share/go/src/github.com/keybase/client/packaging/linux/deb/package_binaries.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/53j1wbbir5qswpgfz1qg3125w6x1akin-keybase-2.0.0/share/go/src/github.com/keybase/client/packaging/linux/test_all_credentials.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/53j1wbbir5qswpgfz1qg3125w6x1akin-keybase-2.0.0/share/go/src/github.com/keybase/client/packaging/linux/build_and_push_packages.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/53j1wbbir5qswpgfz1qg3125w6x1akin-keybase-2.0.0/share/go/src/github.com/keybase/client/packaging/linux/post_install.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/53j1wbbir5qswpgfz1qg3125w6x1akin-keybase-2.0.0/share/go/src/github.com/keybase/client/packaging/linux/docker_build.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/53j1wbbir5qswpgfz1qg3125w6x1akin-keybase-2.0.0/share/go/src/github.com/keybase/client/packaging/linux/run_keybase: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/53j1wbbir5qswpgfz1qg3125w6x1akin-keybase-2.0.0/share/go/src/github.com/keybase/client/packaging/linux/build_binaries.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/53j1wbbir5qswpgfz1qg3125w6x1akin-keybase-2.0.0/share/go/src/github.com/keybase/client/packaging/linux/inside_docker_main.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/53j1wbbir5qswpgfz1qg3125w6x1akin-keybase-2.0.0...
/nix/store/578r8q0883mf52xc0b1vp203j15rs3r1-keybase-2.0.0-bin
```

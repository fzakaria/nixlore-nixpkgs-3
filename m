From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 4.10.0 -> 5.0.0
Date: Wed, 20 Jun 2018 19:25:46 +0000
Message-ID: <42306.c398867572@nixpkgs.nixlore.dev>
In-Reply-To: <42306@nixpkgs.nixlore.dev>
References: <42306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42306#issuecomment-398867572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42306&attempt_id=682b6cad-c3a3-47d9-87a7-c1b54d784b94)

Attempted: mattermost

Partial log (click to expand)
```
/nix/store/zw5a2pa1ii9v9v917zcxy6kbhax102z6-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/pelletier/go-toml/fuzz.sh: interpreter directive changed from " /bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/zw5a2pa1ii9v9v917zcxy6kbhax102z6-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/pelletier/go-toml/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/zw5a2pa1ii9v9v917zcxy6kbhax102z6-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/prometheus/procfs/ttar: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/zw5a2pa1ii9v9v917zcxy6kbhax102z6-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/go.uber.org/zap/check_license.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash -e"
/nix/store/zw5a2pa1ii9v9v917zcxy6kbhax102z6-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/zw5a2pa1ii9v9v917zcxy6kbhax102z6-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/zw5a2pa1ii9v9v917zcxy6kbhax102z6-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/gopkg.in/olivere/elastic.v5/run-es.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
building '/nix/store/8qf954hbbl0d2wy2rp5ygcsw82vdk8qn-mattermost-5.0.0.drv'...
created 6 symlinks in user environment
/nix/store/dmckyb43qldqz01fpi3qg5aibgi2mqlx-mattermost-5.0.0
```

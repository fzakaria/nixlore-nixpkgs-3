From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Keybase 1.0.44
Date: Fri, 02 Mar 2018 21:09:32 +0000
Message-ID: <36154.c370053083@nixpkgs.nixlore.dev>
In-Reply-To: <36154@nixpkgs.nixlore.dev>
References: <36154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36154#issuecomment-370053083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36154&attempt_id=feb8febf-0dde-471f-b284-e3ba2f3c81d2)

Partial log (click to expand)
```
/nix/store/53yk0v9y9gfgci5kifzirhbwzldwfb2b-keybase-1.0.44/share/go/src/github.com/keybase/client/packaging/github/kbfs.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/53yk0v9y9gfgci5kifzirhbwzldwfb2b-keybase-1.0.44/share/go/src/github.com/keybase/client/packaging/github/keybase.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/53yk0v9y9gfgci5kifzirhbwzldwfb2b-keybase-1.0.44/share/go/src/github.com/keybase/client/packaging/check_status_and_pull.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/53yk0v9y9gfgci5kifzirhbwzldwfb2b-keybase-1.0.44/share/go/src/github.com/keybase/client/packaging/ios/build_and_publish.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/53yk0v9y9gfgci5kifzirhbwzldwfb2b-keybase-1.0.44/share/go/src/github.com/keybase/client/packaging/slack/send.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/53yk0v9y9gfgci5kifzirhbwzldwfb2b-keybase-1.0.44/share/go/src/github.com/keybase/client/packaging/brew/brew.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-keybase-1.0.44.drv-0 in /nix/store/53yk0v9y9gfgci5kifzirhbwzldwfb2b-keybase-1.0.44...
/nix/store/slr907q9vd6lanr6p8n0lycg77d8vvc3-keybase-1.0.44-bin
/nix/store/6khspp38lmrrvlxpyr176kbid480bzds-kbfs-1.0.44-bin
/nix/store/n2lv5qhq17i6rwdj70bqvc4d5njl8hsm-keybase-gui-1.0.44-20180223200436.9a9ccec79
```

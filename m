From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 4.7.2 -> 4.8.0
Date: Fri, 16 Mar 2018 22:32:35 +0000
Message-ID: <37200.c373862687@nixpkgs.nixlore.dev>
In-Reply-To: <37200@nixpkgs.nixlore.dev>
References: <37200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37200#issuecomment-373862687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37200&attempt_id=758bbf65-d8e6-4d94-a3e2-edfc4ceb6e11)

Attempted: mattermost

Partial log (click to expand)
```
/nix/store/gynzhagbvgdsh88wkpsygihifygihqyr-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/golang/protobuf/ptypes/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash -e"
/nix/store/gynzhagbvgdsh88wkpsygihifygihqyr-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/golang/freetype/testdata/make-other-hinting-txts.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/gynzhagbvgdsh88wkpsygihifygihqyr-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/lib/pq/.travis.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/gynzhagbvgdsh88wkpsygihifygihqyr-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/mattermost/gorp/test_all.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash -e"
/nix/store/gynzhagbvgdsh88wkpsygihifygihqyr-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/mattermost/rsc/mkapp: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/gynzhagbvgdsh88wkpsygihifygihqyr-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/olivere/elastic/run-es.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/gynzhagbvgdsh88wkpsygihifygihqyr-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash -e"
/nix/store/gynzhagbvgdsh88wkpsygihifygihqyr-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/gopkg.in/olivere/elastic.v5/run-es.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/gynzhagbvgdsh88wkpsygihifygihqyr-mattermost-4.8.0...
/nix/store/qikzd87f5r6g47yhazyirqws19r75khj-mattermost-4.8.0-bin
```

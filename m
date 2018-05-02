From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 4.8.0 -> 4.9.1
Date: Wed, 02 May 2018 18:44:16 +0000
Message-ID: <39876.c386080409@nixpkgs.nixlore.dev>
In-Reply-To: <39876@nixpkgs.nixlore.dev>
References: <39876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39876#issuecomment-386080409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39876&attempt_id=3028cb3a-0a20-4834-a021-aa296327f378)

Attempted: mattermost

Partial log (click to expand)
```
/nix/store/blkgn1bdxd2pfzngy43if2rhaqd9qjmr-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/stretchr/testify/.travis.govet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/blkgn1bdxd2pfzngy43if2rhaqd9qjmr-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/blkgn1bdxd2pfzngy43if2rhaqd9qjmr-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/blkgn1bdxd2pfzngy43if2rhaqd9qjmr-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/blkgn1bdxd2pfzngy43if2rhaqd9qjmr-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/blkgn1bdxd2pfzngy43if2rhaqd9qjmr-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/blkgn1bdxd2pfzngy43if2rhaqd9qjmr-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash -e"
/nix/store/blkgn1bdxd2pfzngy43if2rhaqd9qjmr-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/gopkg.in/olivere/elastic.v5/run-es.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/blkgn1bdxd2pfzngy43if2rhaqd9qjmr-mattermost-4.9.1...
/nix/store/h1l9sf7b7x6hz9xknj0ngxinvaf97vq3-mattermost-4.9.1-bin
```

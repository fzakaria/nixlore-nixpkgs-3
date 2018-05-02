From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 10.6.0 -> 10.7.1
Date: Wed, 02 May 2018 18:35:05 +0000
Message-ID: <39870.c386077596@nixpkgs.nixlore.dev>
In-Reply-To: <39870@nixpkgs.nixlore.dev>
References: <39870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39870#issuecomment-386077596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39870&attempt_id=14f45f09-8e21-4779-ab5d-1b113bd2c10f)

Attempted: gitlab-runner

Partial log (click to expand)
```
/nix/store/982c5nyrssbz41msm8drzzs85abi53cp-gitlab-runner-10.7.1/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/clear-docker-cache: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/982c5nyrssbz41msm8drzzs85abi53cp-gitlab-runner-10.7.1/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/post-install: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/982c5nyrssbz41msm8drzzs85abi53cp-gitlab-runner-10.7.1/share/go/src/gitlab.com/gitlab-org/gitlab-runner/packaging/root/usr/share/gitlab-runner/pre-remove: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/982c5nyrssbz41msm8drzzs85abi53cp-gitlab-runner-10.7.1/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/changelog2releasepost: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/982c5nyrssbz41msm8drzzs85abi53cp-gitlab-runner-10.7.1/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/check_race_conditions: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/982c5nyrssbz41msm8drzzs85abi53cp-gitlab-runner-10.7.1/share/go/src/gitlab.com/gitlab-org/gitlab-runner/scripts/codequality: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/982c5nyrssbz41msm8drzzs85abi53cp-gitlab-runner-10.7.1/share/go/src/gitlab.com/gitlab-org/gitlab-runner/tests/test_installation.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/982c5nyrssbz41msm8drzzs85abi53cp-gitlab-runner-10.7.1/share/go/src/gitlab.com/gitlab-org/gitlab-runner/vendor/github.com/docker/docker/hack/generate-authors.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/982c5nyrssbz41msm8drzzs85abi53cp-gitlab-runner-10.7.1...
/nix/store/lj6ll55y5rzk1092w0c50vdbvly9n3bv-gitlab-runner-10.7.1-bin
```

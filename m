From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns: 20.1 -> 20.2
Date: Wed, 02 May 2018 14:45:02 +0000
Message-ID: <39858.c386002887@nixpkgs.nixlore.dev>
In-Reply-To: <39858@nixpkgs.nixlore.dev>
References: <39858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39858#issuecomment-386002887
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39858&attempt_id=be7b1ee9-716d-4074-b725-695594e9bbba)

Attempted: cjdns

Partial log (click to expand)
```
/nix/store/rw5wanlahnp387z4qw7dnnci99lqknij-cjdns-20.2/share/cjdns/contrib/docker/entrypoint.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/rw5wanlahnp387z4qw7dnnci99lqknij-cjdns-20.2/share/cjdns/contrib/docker/run: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/rw5wanlahnp387z4qw7dnnci99lqknij-cjdns-20.2/share/cjdns/contrib/bash/ip6tables.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh -e"
/nix/store/rw5wanlahnp387z4qw7dnnci99lqknij-cjdns-20.2/share/cjdns/contrib/android/cjdroid-build.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/rw5wanlahnp387z4qw7dnnci99lqknij-cjdns-20.2/share/cjdns/contrib/android/cjdroid/install.sh: interpreter directive changed from "/system/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/rw5wanlahnp387z4qw7dnnci99lqknij-cjdns-20.2/share/cjdns/contrib/android/cjdroid/files/99cjdroute: interpreter directive changed from "/system/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/rw5wanlahnp387z4qw7dnnci99lqknij-cjdns-20.2/share/cjdns/contrib/android/cjdroid/files/cjdaemon: interpreter directive changed from "/system/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/rw5wanlahnp387z4qw7dnnci99lqknij-cjdns-20.2/share/cjdns/contrib/android/cjdroid/files/cjdctl: interpreter directive changed from "/system/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/rw5wanlahnp387z4qw7dnnci99lqknij-cjdns-20.2...
/nix/store/rw5wanlahnp387z4qw7dnnci99lqknij-cjdns-20.2
```

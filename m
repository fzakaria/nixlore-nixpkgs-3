From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.1.0 -> 5.1.1
Date: Mon, 07 May 2018 14:24:52 +0000
Message-ID: <40127.c387081567@nixpkgs.nixlore.dev>
In-Reply-To: <40127@nixpkgs.nixlore.dev>
References: <40127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40127#issuecomment-387081567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40127&attempt_id=f793b0ff-75d7-45a4-9079-f246d2deab96)

Attempted: grafana

Partial log (click to expand)
```
/nix/store/j93x4q7vyhsmbfy0qgg70x4dddz4d8jd-grafana-5.1.1/share/go/src/github.com/grafana/grafana/scripts/build/build_container.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/j93x4q7vyhsmbfy0qgg70x4dddz4d8jd-grafana-5.1.1/share/go/src/github.com/grafana/grafana/scripts/build/deploy.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/j93x4q7vyhsmbfy0qgg70x4dddz4d8jd-grafana-5.1.1/share/go/src/github.com/grafana/grafana/scripts/build/sign_packages.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/j93x4q7vyhsmbfy0qgg70x4dddz4d8jd-grafana-5.1.1/share/go/src/github.com/grafana/grafana/scripts/circle-test-backend.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/j93x4q7vyhsmbfy0qgg70x4dddz4d8jd-grafana-5.1.1/share/go/src/github.com/grafana/grafana/scripts/circle-test-frontend.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/j93x4q7vyhsmbfy0qgg70x4dddz4d8jd-grafana-5.1.1/share/go/src/github.com/grafana/grafana/scripts/import_many_dashboards.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/j93x4q7vyhsmbfy0qgg70x4dddz4d8jd-grafana-5.1.1/share/go/src/github.com/grafana/grafana/scripts/trigger_grafana_packer.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/j93x4q7vyhsmbfy0qgg70x4dddz4d8jd-grafana-5.1.1/share/go/src/github.com/grafana/grafana/scripts/trigger_windows_build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/j93x4q7vyhsmbfy0qgg70x4dddz4d8jd-grafana-5.1.1...
/nix/store/m135bi1vbr278ddz2x7zpmnbd6yb05kq-grafana-5.1.1-bin
```

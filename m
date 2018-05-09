From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.1.1 -> 5.1.2
Date: Wed, 09 May 2018 12:04:20 +0000
Message-ID: <40216.c387716680@nixpkgs.nixlore.dev>
In-Reply-To: <40216@nixpkgs.nixlore.dev>
References: <40216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40216#issuecomment-387716680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40216&attempt_id=f919d513-1444-49d1-b56a-f93e82edbc9e)

Attempted: grafana

Partial log (click to expand)
```
/nix/store/fml43m077n2qa5vgaxjm8s0dkz0xsbd0-grafana-5.1.2/share/go/src/github.com/grafana/grafana/scripts/build/build_container.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/fml43m077n2qa5vgaxjm8s0dkz0xsbd0-grafana-5.1.2/share/go/src/github.com/grafana/grafana/scripts/build/deploy.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/fml43m077n2qa5vgaxjm8s0dkz0xsbd0-grafana-5.1.2/share/go/src/github.com/grafana/grafana/scripts/build/sign_packages.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/fml43m077n2qa5vgaxjm8s0dkz0xsbd0-grafana-5.1.2/share/go/src/github.com/grafana/grafana/scripts/circle-test-backend.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/fml43m077n2qa5vgaxjm8s0dkz0xsbd0-grafana-5.1.2/share/go/src/github.com/grafana/grafana/scripts/circle-test-frontend.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/fml43m077n2qa5vgaxjm8s0dkz0xsbd0-grafana-5.1.2/share/go/src/github.com/grafana/grafana/scripts/import_many_dashboards.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/fml43m077n2qa5vgaxjm8s0dkz0xsbd0-grafana-5.1.2/share/go/src/github.com/grafana/grafana/scripts/trigger_grafana_packer.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/fml43m077n2qa5vgaxjm8s0dkz0xsbd0-grafana-5.1.2/share/go/src/github.com/grafana/grafana/scripts/trigger_windows_build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/fml43m077n2qa5vgaxjm8s0dkz0xsbd0-grafana-5.1.2...
/nix/store/5y8k4wayklcmwc6jb3jz2ijs7lbzjif8-grafana-5.1.2-bin
```

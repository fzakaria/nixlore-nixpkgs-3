From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: do not wrap with `go get` tools
Date: Fri, 12 Oct 2018 20:27:44 +0000
Message-ID: <48284.c429452762@nixpkgs.nixlore.dev>
In-Reply-To: <48284@nixpkgs.nixlore.dev>
References: <48284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48284#issuecomment-429452762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48284&attempt_id=0f88ba6c-4a96-45a3-a5b5-f2aa2ccf68b1)

Attempted: grafana, prometheus_2

Partial log (click to expand)
```
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/da0c4lb91c18x2nwribfkxzl8h3a3slb-prometheus-2.4.3-bin/bin
patching script interpreter paths in /nix/store/da0c4lb91c18x2nwribfkxzl8h3a3slb-prometheus-2.4.3-bin
checking for references to /build in /nix/store/da0c4lb91c18x2nwribfkxzl8h3a3slb-prometheus-2.4.3-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/wwciglav8cqs8rbq2gjzlcn2gd8lqw5g-prometheus-2.4.3
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wwciglav8cqs8rbq2gjzlcn2gd8lqw5g-prometheus-2.4.3
checking for references to /build in /nix/store/wwciglav8cqs8rbq2gjzlcn2gd8lqw5g-prometheus-2.4.3...
/nix/store/skv3bgdf4dpywb8f7km3xwmpb4m4icvr-grafana-5.2.4-bin
/nix/store/da0c4lb91c18x2nwribfkxzl8h3a3slb-prometheus-2.4.3-bin
```

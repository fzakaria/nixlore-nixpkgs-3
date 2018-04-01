From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_10: 1.10 -> 1.10.1, g_1_9: 1.9.4 -> 1.9.5
Date: Sun, 01 Apr 2018 15:34:11 +0000
Message-ID: <38233.c377794809@nixpkgs.nixlore.dev>
In-Reply-To: <38233@nixpkgs.nixlore.dev>
References: <38233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38233#issuecomment-377794809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38233&attempt_id=c73ba68b-be12-42c7-b89f-dfdbd05e14ce)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/sgnj49qy8blb634g1vi6n1lq09nfmc1i-kubernetes-1.9.1-man
checking for references to /build in /nix/store/sgnj49qy8blb634g1vi6n1lq09nfmc1i-kubernetes-1.9.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/icbqlq7pcyfkv1d0rszgmd77ldf17gp9-kubernetes-1.9.1-pause
shrinking /nix/store/icbqlq7pcyfkv1d0rszgmd77ldf17gp9-kubernetes-1.9.1-pause/bin/pause
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/icbqlq7pcyfkv1d0rszgmd77ldf17gp9-kubernetes-1.9.1-pause/bin
patching script interpreter paths in /nix/store/icbqlq7pcyfkv1d0rszgmd77ldf17gp9-kubernetes-1.9.1-pause
checking for references to /build in /nix/store/icbqlq7pcyfkv1d0rszgmd77ldf17gp9-kubernetes-1.9.1-pause...
/nix/store/y4gybxhf7j1zd9baaq1vpvp6acv30rc5-kubernetes-1.9.1
```

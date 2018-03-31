From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: add kubectl zsh completion
Date: Sat, 31 Mar 2018 19:57:31 +0000
Message-ID: <38228.c377719097@nixpkgs.nixlore.dev>
In-Reply-To: <38228@nixpkgs.nixlore.dev>
References: <38228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38228#issuecomment-377719097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38228&attempt_id=11789ce7-a6b0-49c0-b702-7cf69006751b)

Attempted: kubernetes

Partial log (click to expand)
```
    cmd/genkubedocs
    cmd/genman
    cmd/genyaml
make: Leaving directory '/tmp/nix-build-kubernetes-1.9.1.drv-0/source'
installing
patching script interpreter paths in /nix/store/j1rdyq0vyx03z77im8iqidg214m4a4fy-kubernetes-1.9.1/bin/kube-addons
/nix/store/j1rdyq0vyx03z77im8iqidg214m4a4fy-kubernetes-1.9.1/bin/kube-addons: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/6kz2vbh98s2r1pfshidkzhiy2s2qdw0a-stdenv-linux/setup: line 1233: /share/zsh/site-functions/_kubectl: No such file or directory
builder for ‘/nix/store/rlfmc0vjnfy5xmgjpik4f2zl8afn6kay-kubernetes-1.9.1.drv’ failed with exit code 1
error: build of ‘/nix/store/rlfmc0vjnfy5xmgjpik4f2zl8afn6kay-kubernetes-1.9.1.drv’ failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoda: 1.7.1 -> 1.7.3
Date: Fri, 02 Nov 2018 20:26:09 +0000
Message-ID: <49654.c435498679@nixpkgs.nixlore.dev>
In-Reply-To: <49654@nixpkgs.nixlore.dev>
References: <49654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49654#issuecomment-435498679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49654&attempt_id=ad29229b-b86a-4d1d-b739-2a9f0a4558ff)

Attempted: rivet, fastnlo

Partial log (click to expand)
```
/nix/store/7bqqlg1a1r273wfyq6ybh9flj9zdyv1r-rivet-2.6.1/bin/.rivet-findid-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
/nix/store/7bqqlg1a1r273wfyq6ybh9flj9zdyv1r-rivet-2.6.1/bin/.rivet-config-wrapped: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/7bqqlg1a1r273wfyq6ybh9flj9zdyv1r-rivet-2.6.1/bin/.rivet-cmphistos-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
/nix/store/7bqqlg1a1r273wfyq6ybh9flj9zdyv1r-rivet-2.6.1/bin/.rivet-buildplugin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/7bqqlg1a1r273wfyq6ybh9flj9zdyv1r-rivet-2.6.1/bin/.rivet-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
/nix/store/7bqqlg1a1r273wfyq6ybh9flj9zdyv1r-rivet-2.6.1/bin/.make-plots-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
/nix/store/7bqqlg1a1r273wfyq6ybh9flj9zdyv1r-rivet-2.6.1/bin/.make-pgfplots-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
checking for references to /build in /nix/store/7bqqlg1a1r273wfyq6ybh9flj9zdyv1r-rivet-2.6.1...
/nix/store/7bqqlg1a1r273wfyq6ybh9flj9zdyv1r-rivet-2.6.1
/nix/store/3xr6zk3f5q33im8fd2hfcw1lw5imgmsm-fastnlo_toolkit-2.3.1pre-2402
```

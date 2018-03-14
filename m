From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm6: Build with support for the experimental WASM backend
Date: Wed, 14 Mar 2018 21:07:30 +0000
Message-ID: <37023.c373175138@nixpkgs.nixlore.dev>
In-Reply-To: <37023@nixpkgs.nixlore.dev>
References: <37023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37023#issuecomment-373175138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37023&attempt_id=037d736a-ed51-4e2b-aa53-23f0957ef7d2)

Attempted: llvm_6

Partial log (click to expand)
```
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/2012vxcs4dhdd6i623vbzpzjj3shk1ag-llvm-6.0.0-python
/nix/store/2012vxcs4dhdd6i623vbzpzjj3shk1ag-llvm-6.0.0-python/share/opt-viewer/opt-stats.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/3718rlrfyagq6ld783wa5a09fd6fsxir-python-2.7.14/bin/python2.7"
/nix/store/2012vxcs4dhdd6i623vbzpzjj3shk1ag-llvm-6.0.0-python/share/opt-viewer/opt-diff.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/3718rlrfyagq6ld783wa5a09fd6fsxir-python-2.7.14/bin/python2.7"
/nix/store/2012vxcs4dhdd6i623vbzpzjj3shk1ag-llvm-6.0.0-python/share/opt-viewer/opt-viewer.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/3718rlrfyagq6ld783wa5a09fd6fsxir-python-2.7.14/bin/python2.7"
/nix/store/2012vxcs4dhdd6i623vbzpzjj3shk1ag-llvm-6.0.0-python/share/opt-viewer/optrecord.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/3718rlrfyagq6ld783wa5a09fd6fsxir-python-2.7.14/bin/python2.7"
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wqpvn8nhq0wxn4s71cnr149p3b5hx152-llvm-6.0.0-lib/lib
patching script interpreter paths in /nix/store/wqpvn8nhq0wxn4s71cnr149p3b5hx152-llvm-6.0.0-lib
/nix/store/rrq5bvdhqx23zrkdzpp5pm2p9dy7amab-llvm-6.0.0
```
